import Foundation

public struct FITWriter {
    public enum Value: Sendable {
        case int(Int64)
        case double(Double)
        case string(String)
        case bytes([UInt8])
        case ints([Int64?])
        case invalid
    }

    public struct Field: Sendable {
        public let number: UInt8
        public let baseType: FITBaseType
        public let count: Int

        public init(_ number: UInt8, _ baseType: FITBaseType, count: Int = 1) {
            self.number = number
            self.baseType = baseType
            self.count = count
        }

        public var size: Int {
            baseType.size * count
        }
    }

    public struct DeveloperField: Sendable {
        public let number: UInt8
        public let baseType: FITBaseType
        public let developerDataIndex: UInt8
        public let count: Int

        public init(_ number: UInt8, _ baseType: FITBaseType, index: UInt8 = 0, count: Int = 1) {
            self.number = number
            self.baseType = baseType
            self.developerDataIndex = index
            self.count = count
        }
    }

    struct Definition {
        let fields: [Field]
        let developerFields: [DeveloperField]
        let bigEndian: Bool
    }

    private(set) var records: [UInt8] = []
    private var definitions: [UInt8: Definition] = [:]

    public init() {}

    public mutating func define(local: UInt8, global: UInt16, fields: [Field], developer: [DeveloperField] = [], bigEndian: Bool = false) {
        records.append(0x40 | (developer.isEmpty ? 0 : 0x20) | (local & 0x0F))
        records.append(0)
        records.append(bigEndian ? 1 : 0)
        records += Self.encode(UInt64(global), size: 2, bigEndian: bigEndian)
        records.append(UInt8(fields.count))
        for field in fields {
            records += [field.number, UInt8(field.size), field.baseType.rawValue]
        }
        if !developer.isEmpty {
            records.append(UInt8(developer.count))
            for field in developer {
                records += [field.number, UInt8(field.baseType.size * field.count), field.developerDataIndex]
            }
        }
        definitions[local] = Definition(fields: fields, developerFields: developer, bigEndian: bigEndian)
    }

    public mutating func write(local: UInt8, _ values: [Value], developer: [Value] = []) {
        records.append(local & 0x0F)
        appendValues(local: local, values, developer: developer)
    }

    public mutating func writeCompressed(local: UInt8, timeOffset: UInt8, _ values: [Value]) {
        records.append(0x80 | ((local & 0x03) << 5) | (timeOffset & 0x1F))
        appendValues(local: local, values, developer: [])
    }

    mutating func raw(_ bytes: [UInt8]) {
        records += bytes
    }

    private mutating func appendValues(local: UInt8, _ values: [Value], developer: [Value]) {
        guard let definition = definitions[local] else {
            preconditionFailure("Local message \(local) is not defined")
        }
        for (field, value) in Swift.zip(definition.fields, values) {
            records += Self.encode(value, baseType: field.baseType, count: field.count, bigEndian: definition.bigEndian)
        }
        for (field, value) in Swift.zip(definition.developerFields, developer) {
            records += Self.encode(value, baseType: field.baseType, count: field.count, bigEndian: definition.bigEndian)
        }
    }

    public func data(protocolVersion: UInt8 = 0x20, profileVersion: UInt16 = 21_171) -> Data {
        data(headerSize: 14, protocolVersion: protocolVersion, profileVersion: profileVersion, headerCRC: true, corruptFileCRC: false)
    }

    func data(headerSize: Int, protocolVersion: UInt8 = 0x20, profileVersion: UInt16 = 21_171, headerCRC: Bool = true, corruptFileCRC: Bool = false) -> Data {
        var bytes: [UInt8] = [UInt8(headerSize), protocolVersion]
        bytes += Self.encode(UInt64(profileVersion), size: 2, bigEndian: false)
        bytes += Self.encode(UInt64(records.count), size: 4, bigEndian: false)
        bytes += Array(".FIT".utf8)
        if headerSize >= 14 {
            let crc = headerCRC ? FITChecksum.crc16(bytes) : 0
            bytes += Self.encode(UInt64(crc), size: 2, bigEndian: false)
        }
        bytes += records
        var crc = FITChecksum.crc16(bytes)
        if corruptFileCRC {
            crc ^= 0xFFFF
        }
        bytes += Self.encode(UInt64(crc), size: 2, bigEndian: false)
        return Data(bytes)
    }

    static func encode(_ value: Value, baseType: FITBaseType, count: Int, bigEndian: Bool) -> [UInt8] {
        let size = baseType.size * count
        switch value {
        case .invalid:
            if baseType == .string {
                return [UInt8](repeating: 0, count: size)
            }
            return (0..<count).flatMap { _ in encode(baseType.invalidBits, size: baseType.size, bigEndian: bigEndian) }
        case .string(let text):
            var bytes = Array(text.utf8.prefix(size - 1))
            bytes += [UInt8](repeating: 0, count: size - bytes.count)
            return bytes
        case .bytes(let bytes):
            return Array((bytes + [UInt8](repeating: 0, count: max(0, size - bytes.count))).prefix(size))
        case .int(let number):
            return encode(UInt64(bitPattern: number), size: baseType.size, bigEndian: bigEndian)
        case .double(let number):
            let bits = baseType == .float32 ? UInt64(Float(number).bitPattern) : number.bitPattern
            return encode(bits, size: baseType.size, bigEndian: bigEndian)
        case .ints(let numbers):
            let padded = numbers + [Int64?](repeating: nil, count: max(0, count - numbers.count))
            return padded.prefix(count).flatMap { number in
                encode(number.map { UInt64(bitPattern: $0) } ?? baseType.invalidBits, size: baseType.size, bigEndian: bigEndian)
            }
        }
    }

    static func encode(_ value: UInt64, size: Int, bigEndian: Bool) -> [UInt8] {
        let little = (0..<size).map { UInt8(truncatingIfNeeded: value >> (8 * UInt64($0))) }
        return bigEndian ? little.reversed() : little
    }

    public static func zip(name: String, contents: Data) -> Data {
        let data = [UInt8](contents)
        let crc = FITChecksum.crc32(data)
        let nameBytes = Array(name.utf8)
        func u16(_ value: Int) -> [UInt8] { encode(UInt64(value), size: 2, bigEndian: false) }
        func u32(_ value: UInt64) -> [UInt8] { encode(value, size: 4, bigEndian: false) }
        var local: [UInt8] = u32(0x0403_4B50) + u16(20) + u16(0) + u16(0) + u16(0) + u16(0)
        local += u32(UInt64(crc)) + u32(UInt64(data.count)) + u32(UInt64(data.count)) + u16(nameBytes.count) + u16(0) + nameBytes
        let directoryOffset = local.count + data.count
        var central: [UInt8] = u32(0x0201_4B50) + u16(20) + u16(20) + u16(0) + u16(0) + u16(0) + u16(0)
        central += u32(UInt64(crc)) + u32(UInt64(data.count)) + u32(UInt64(data.count)) + u16(nameBytes.count) + u16(0) + u16(0)
        central += u16(0) + u16(0) + u32(0) + u32(0) + nameBytes
        let end: [UInt8] = u32(0x0605_4B50) + u16(0) + u16(0) + u16(1) + u16(1) + u32(UInt64(central.count)) + u32(UInt64(directoryOffset)) + u16(0)
        return Data(local + data + central + end)
    }
}
