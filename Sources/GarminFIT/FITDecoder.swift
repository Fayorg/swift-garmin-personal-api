import Foundation

struct FITDecoder {
    struct FieldDefinition {
        let number: UInt8
        let size: Int
        let baseType: FITBaseType?
    }

    struct DeveloperFieldDefinition {
        let number: UInt8
        let size: Int
        let developerDataIndex: UInt8
    }

    struct Definition {
        let globalNumber: UInt16
        let bigEndian: Bool
        let fields: [FieldDefinition]
        let developerFields: [DeveloperFieldDefinition]
        let size: Int
    }

    static let timestampField: UInt8 = 253
    static let fieldDescriptionMessage: UInt16 = 206

    let bytes: [UInt8]
    var file = FITRawFile()

    init(bytes: [UInt8]) {
        self.bytes = bytes
    }

    mutating func decode() throws -> FITRawFile {
        var offset = 0
        while offset < bytes.count {
            guard let header = header(at: offset) else {
                if offset == 0 {
                    throw FITError.notFIT
                }
                file.issues.append(.trailingBytes(count: bytes.count - offset))
                break
            }
            file.headers.append(header)
            if header.size >= 14 {
                let stored = uint16(offset + 12, bigEndian: false)
                if stored != 0, stored != FITChecksum.crc16(bytes[offset..<(offset + 12)]) {
                    file.issues.append(.headerCRCMismatch)
                }
            }
            let start = offset + header.size
            let end = start + header.dataSize
            let complete = decodeRecords(from: start, to: min(end, bytes.count))
            guard complete, end <= bytes.count else {
                if complete {
                    file.issues.append(.truncated(offset: bytes.count))
                }
                break
            }
            guard end + 2 <= bytes.count else {
                file.issues.append(.truncated(offset: bytes.count))
                break
            }
            if uint16(end, bigEndian: false) != FITChecksum.crc16(bytes[offset..<end]) {
                file.issues.append(.fileCRCMismatch)
            }
            offset = end + 2
        }
        guard !file.headers.isEmpty else {
            throw FITError.notFIT
        }
        return file
    }

    func header(at offset: Int) -> FITHeader? {
        guard bytes.count - offset >= 12 else {
            return nil
        }
        let size = Int(bytes[offset])
        guard size >= 12, offset + size <= bytes.count, Array(bytes[(offset + 8)..<(offset + 12)]) == Array(".FIT".utf8) else {
            return nil
        }
        return FITHeader(
            size: size,
            protocolVersion: bytes[offset + 1],
            profileVersion: uint16(offset + 2, bigEndian: false),
            dataSize: Int(uint32(offset + 4, bigEndian: false))
        )
    }

    mutating func decodeRecords(from start: Int, to end: Int) -> Bool {
        var definitions: [Int: Definition] = [:]
        var lastTimestamp: UInt32?
        var position = start
        while position < end {
            let recordStart = position
            let recordHeader = bytes[position]
            position += 1
            if recordHeader & 0x80 != 0 {
                let localType = Int((recordHeader >> 5) & 0x03)
                guard let definition = definitions[localType] else {
                    file.issues.append(.undefinedLocalMessage(localType: localType, offset: recordStart))
                    return false
                }
                guard position + definition.size <= end else {
                    file.issues.append(.truncated(offset: recordStart))
                    return false
                }
                var message = read(definition, at: position)
                position += definition.size
                let timeOffset = UInt32(recordHeader & 0x1F)
                if let last = lastTimestamp {
                    var timestamp = (last & ~UInt32(0x1F)) + timeOffset
                    if timeOffset < last & 0x1F {
                        timestamp &+= 0x20
                    }
                    lastTimestamp = timestamp
                    if message.field(Self.timestampField) == nil {
                        message.fields.append(FITRawField(number: Self.timestampField, baseType: .uint32, size: 4, value: .int(Int64(timestamp))))
                    }
                }
                append(message)
            } else if recordHeader & 0x40 != 0 {
                let localType = Int(recordHeader & 0x0F)
                guard let (definition, next) = readDefinition(at: position, end: end, developer: recordHeader & 0x20 != 0) else {
                    file.issues.append(.truncated(offset: recordStart))
                    return false
                }
                definitions[localType] = definition
                position = next
            } else {
                let localType = Int(recordHeader & 0x0F)
                guard let definition = definitions[localType] else {
                    file.issues.append(.undefinedLocalMessage(localType: localType, offset: recordStart))
                    return false
                }
                guard position + definition.size <= end else {
                    file.issues.append(.truncated(offset: recordStart))
                    return false
                }
                let message = read(definition, at: position)
                position += definition.size
                if let timestamp = message.field(Self.timestampField)?.value.intValue, timestamp >= 0, timestamp <= Int64(UInt32.max) {
                    lastTimestamp = UInt32(timestamp)
                }
                append(message)
            }
        }
        return true
    }

    mutating func append(_ message: FITRawMessage) {
        if message.globalNumber == Self.fieldDescriptionMessage, let description = Self.developerDescription(message) {
            file.developerFields[description.key] = description
        }
        file.messages.append(message)
    }

    func readDefinition(at start: Int, end: Int, developer: Bool) -> (Definition, Int)? {
        var position = start
        guard position + 5 <= end else {
            return nil
        }
        let bigEndian = bytes[position + 1] == 1
        let globalNumber = uint16(position + 2, bigEndian: bigEndian)
        let count = Int(bytes[position + 4])
        position += 5
        guard position + count * 3 <= end else {
            return nil
        }
        var fields: [FieldDefinition] = []
        var size = 0
        for index in 0..<count {
            let base = position + index * 3
            let fieldSize = Int(bytes[base + 1])
            fields.append(FieldDefinition(number: bytes[base], size: fieldSize, baseType: FITBaseType(byte: bytes[base + 2])))
            size += fieldSize
        }
        position += count * 3
        var developerFields: [DeveloperFieldDefinition] = []
        if developer {
            guard position + 1 <= end else {
                return nil
            }
            let developerCount = Int(bytes[position])
            position += 1
            guard position + developerCount * 3 <= end else {
                return nil
            }
            for index in 0..<developerCount {
                let base = position + index * 3
                let fieldSize = Int(bytes[base + 1])
                developerFields.append(DeveloperFieldDefinition(number: bytes[base], size: fieldSize, developerDataIndex: bytes[base + 2]))
                size += fieldSize
            }
            position += developerCount * 3
        }
        return (Definition(globalNumber: globalNumber, bigEndian: bigEndian, fields: fields, developerFields: developerFields, size: size), position)
    }

    func read(_ definition: Definition, at start: Int) -> FITRawMessage {
        var position = start
        var fields: [FITRawField] = []
        for field in definition.fields {
            if let value = Self.value(bytes, at: position, size: field.size, baseType: field.baseType, bigEndian: definition.bigEndian) {
                fields.append(FITRawField(number: field.number, baseType: field.baseType, size: field.size, value: value))
            }
            position += field.size
        }
        var developerFields: [FITRawDeveloperField] = []
        for field in definition.developerFields {
            let key = FITDeveloperFieldDescription.Key(developerDataIndex: field.developerDataIndex, number: field.number)
            let baseType = file.developerFields[key]?.baseType ?? .byte
            if let value = Self.value(bytes, at: position, size: field.size, baseType: baseType, bigEndian: definition.bigEndian) {
                developerFields.append(FITRawDeveloperField(developerDataIndex: field.developerDataIndex, number: field.number, value: value))
            }
            position += field.size
        }
        return FITRawMessage(globalNumber: definition.globalNumber, fields: fields, developerFields: developerFields)
    }

    static func value(_ bytes: [UInt8], at start: Int, size: Int, baseType: FITBaseType?, bigEndian: Bool) -> FITRawValue? {
        guard size > 0 else {
            return nil
        }
        let slice = bytes[start..<(start + size)]
        guard let baseType else {
            return slice.allSatisfy({ $0 == 0xFF }) ? nil : .bytes(Array(slice))
        }
        switch baseType {
        case .string:
            let text = String(decoding: slice.prefix { $0 != 0 }, as: UTF8.self).trimmingCharacters(in: .whitespacesAndNewlines)
            return text.isEmpty ? nil : .string(text)
        case .byte:
            return slice.allSatisfy({ $0 == 0xFF }) ? nil : .bytes(Array(slice))
        default:
            break
        }
        guard size % baseType.size == 0 else {
            return .bytes(Array(slice))
        }
        let count = size / baseType.size
        var elements: [FITRawValue?] = []
        elements.reserveCapacity(count)
        for index in 0..<count {
            let bits = Self.bits(bytes, at: start + index * baseType.size, size: baseType.size, bigEndian: bigEndian)
            elements.append(bits == baseType.invalidBits ? nil : element(bits, baseType))
        }
        if count == 1 {
            return elements[0]
        }
        while let last = elements.last, last == nil {
            elements.removeLast()
        }
        return elements.isEmpty ? nil : .array(elements)
    }

    static func element(_ bits: UInt64, _ baseType: FITBaseType) -> FITRawValue {
        switch baseType {
        case .float32:
            return .double(Double(Float(bitPattern: UInt32(truncatingIfNeeded: bits))))
        case .float64:
            return .double(Double(bitPattern: bits))
        case .sint8:
            return .int(Int64(Int8(truncatingIfNeeded: bits)))
        case .sint16:
            return .int(Int64(Int16(truncatingIfNeeded: bits)))
        case .sint32:
            return .int(Int64(Int32(truncatingIfNeeded: bits)))
        case .sint64:
            return .int(Int64(bitPattern: bits))
        default:
            return bits > UInt64(Int64.max) ? .double(Double(bits)) : .int(Int64(bits))
        }
    }

    static func bits(_ bytes: [UInt8], at start: Int, size: Int, bigEndian: Bool) -> UInt64 {
        var value: UInt64 = 0
        for index in 0..<size {
            let byte = UInt64(bytes[start + index])
            if bigEndian {
                value = value << 8 | byte
            } else {
                value |= byte << (8 * UInt64(index))
            }
        }
        return value
    }

    func uint16(_ offset: Int, bigEndian: Bool) -> UInt16 {
        UInt16(Self.bits(bytes, at: offset, size: 2, bigEndian: bigEndian))
    }

    func uint32(_ offset: Int, bigEndian: Bool) -> UInt32 {
        UInt32(Self.bits(bytes, at: offset, size: 4, bigEndian: bigEndian))
    }

    static func developerDescription(_ message: FITRawMessage) -> FITDeveloperFieldDescription? {
        guard let index = message.field(0)?.value.intValue, let number = message.field(1)?.value.intValue,
              (0...255).contains(index), (0...255).contains(number) else {
            return nil
        }
        let baseType = message.field(2)?.value.intValue.flatMap { (0...255).contains($0) ? FITBaseType(byte: UInt8($0)) : nil }
        let scale = message.field(6)?.value.doubleValue
        let offset = message.field(7)?.value.doubleValue
        return FITDeveloperFieldDescription(
            developerDataIndex: UInt8(index),
            number: UInt8(number),
            baseType: baseType,
            name: firstString(message.field(3)?.value),
            units: firstString(message.field(8)?.value),
            scale: scale == 0 ? nil : scale,
            offset: offset,
            nativeMessage: message.field(14)?.value.intValue.flatMap { (0...0xFFFF).contains($0) ? UInt16($0) : nil },
            nativeField: message.field(15)?.value.intValue.flatMap { (0...255).contains($0) ? UInt8($0) : nil }
        )
    }

    static func firstString(_ value: FITRawValue?) -> String? {
        switch value {
        case .string(let text): return text
        case .array(let items): return items.compactMap { $0?.stringValue }.first
        default: return nil
        }
    }
}
