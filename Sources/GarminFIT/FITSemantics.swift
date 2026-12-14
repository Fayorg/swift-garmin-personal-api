import Foundation

struct FITSemantics {
    struct AccumulatorKey: Hashable {
        let message: UInt16
        let field: UInt8
    }

    struct Accumulator {
        var last: Int64
        var total: Int64
    }

    struct Definition {
        let name: String
        let type: FITProfile.ValueType
        let scale: Double
        let offset: Double
        let units: String?
        let components: [FITProfile.Component]
    }

    static let semicircleDegrees = 180.0 / 2_147_483_648.0
    static let relativeTimeLimit: Int64 = 0x1000_0000

    let profile: FITProfile
    let developerFields: [FITDeveloperFieldDescription.Key: FITDeveloperFieldDescription]
    var accumulators: [AccumulatorKey: Accumulator] = [:]

    init(profile: FITProfile, developerFields: [FITDeveloperFieldDescription.Key: FITDeveloperFieldDescription]) {
        self.profile = profile
        self.developerFields = developerFields
    }

    mutating func decode(_ raw: FITRawMessage) -> FITMessage {
        var fields: [FITField] = []
        guard let message = profile.message(raw.globalNumber) else {
            fields = raw.fields.map { FITField(number: $0.number, name: "field_\($0.number)", value: Self.plain($0.value), units: nil) }
            fields += developer(raw)
            return FITMessage(number: raw.globalNumber, name: nil, fields: fields)
        }
        let present = Set(raw.fields.map(\.number))
        var expanded: [FITField] = []
        for field in raw.fields {
            guard let profileField = message.field(field.number) else {
                fields.append(FITField(number: field.number, name: "field_\(field.number)", value: Self.plain(field.value), units: nil))
                continue
            }
            if message.accumulatedFields.contains(field.number), let value = field.value.intValue {
                accumulators[AccumulatorKey(message: message.number, field: field.number)] = Accumulator(last: value, total: value)
            }
            let definition = Self.definition(profileField, raw: raw)
            if !definition.components.isEmpty {
                expanded += expand(field, definition.components, message: message, present: present)
                if case .bytes = field.value {
                    continue
                }
            }
            let (value, units) = convert(field.value, definition)
            fields.append(FITField(number: field.number, name: definition.name, value: value, units: units))
        }
        var seen = Set(fields.map(\.number))
        for field in expanded where !seen.contains(field.number) {
            fields.append(field)
            seen.insert(field.number)
        }
        fields += developer(raw)
        return FITMessage(number: raw.globalNumber, name: message.name, fields: fields)
    }

    static func definition(_ field: FITProfile.Field, raw: FITRawMessage) -> Definition {
        for subfield in field.subfields {
            let matches = subfield.references.contains { reference in
                raw.field(reference.fieldNumber)?.value.intValue == reference.value
            }
            if matches {
                return Definition(name: subfield.name, type: subfield.type, scale: subfield.scale, offset: subfield.offset, units: subfield.units, components: subfield.components)
            }
        }
        return Definition(name: field.name, type: field.type, scale: field.scale, offset: field.offset, units: field.units, components: field.components)
    }

    mutating func expand(_ field: FITRawField, _ components: [FITProfile.Component], message: FITProfile.Message, present: Set<UInt8>) -> [FITField] {
        guard var bits = Self.bitStream(field) else {
            return []
        }
        var output: [FITField] = []
        for component in components {
            guard component.bits > 0, component.bits <= 64, bits.count >= component.bits else {
                break
            }
            var value: Int64 = 0
            for index in 0..<component.bits where bits[index] {
                value |= Int64(1) << Int64(index)
            }
            bits.removeFirst(component.bits)
            if component.accumulate {
                value = accumulate(message: message.number, field: component.fieldNumber, value: value, bits: component.bits)
            }
            guard !present.contains(component.fieldNumber), let target = message.field(component.fieldNumber) else {
                continue
            }
            let physical = Double(value) / component.scale - component.offset
            let definition = Definition(name: target.name, type: target.type, scale: 1, offset: 0, units: component.units ?? target.units, components: [])
            let raw: FITRawValue = component.scale == 1 && component.offset == 0 ? .int(value) : .double(physical)
            let (converted, units) = convert(raw, definition)
            output.append(FITField(number: target.number, name: target.name, value: converted, units: units))
        }
        return output
    }

    mutating func accumulate(message: UInt16, field: UInt8, value: Int64, bits: Int) -> Int64 {
        let key = AccumulatorKey(message: message, field: field)
        let mask: Int64 = bits >= 63 ? Int64.max : (Int64(1) << Int64(bits)) - 1
        guard var accumulator = accumulators[key] else {
            accumulators[key] = Accumulator(last: value, total: value)
            return value
        }
        accumulator.total += (value - (accumulator.last & mask)) & mask
        accumulator.last = value
        accumulators[key] = accumulator
        return accumulator.total
    }

    static func bitStream(_ field: FITRawField) -> [Bool]? {
        let elementBits = (field.baseType?.size ?? 1) * 8
        func bits(of number: UInt64, count: Int) -> [Bool] {
            (0..<count).map { number >> UInt64($0) & 1 == 1 }
        }
        switch field.value {
        case .int(let value):
            return bits(of: UInt64(bitPattern: value), count: min(64, field.size * 8))
        case .bytes(let bytes):
            return bytes.flatMap { bits(of: UInt64($0), count: 8) }
        case .array(let items):
            var stream: [Bool] = []
            for item in items {
                guard let number = item?.intValue else {
                    return stream.isEmpty ? nil : stream
                }
                stream += bits(of: UInt64(bitPattern: number), count: elementBits)
            }
            return stream
        default:
            return nil
        }
    }

    func convert(_ value: FITRawValue, _ definition: Definition) -> (FITValue, String?) {
        let isSemicircles = definition.units == "semicircles"
        let units = isSemicircles ? "degrees" : definition.units
        return (convertValue(value, definition, semicircles: isSemicircles), units)
    }

    func convertValue(_ value: FITRawValue, _ definition: Definition, semicircles: Bool) -> FITValue {
        switch value {
        case .array(let items):
            return .array(items.map { $0.map { convertValue($0, definition, semicircles: semicircles) } })
        case .string(let text):
            return .string(text)
        case .bytes(let bytes):
            return .bytes(bytes)
        case .int(let number):
            return convertNumber(number, definition, semicircles: semicircles)
        case .double(let number):
            if semicircles {
                return .double(number * Self.semicircleDegrees)
            }
            return Self.scaled(number, definition)
        }
    }

    func convertNumber(_ number: Int64, _ definition: Definition, semicircles: Bool) -> FITValue {
        if semicircles {
            return .double(Double(number) * Self.semicircleDegrees)
        }
        let unscaled = definition.scale == 1 && definition.offset == 0
        switch definition.type {
        case .enumeration(let table):
            if unscaled, let name = table.values[number] {
                return .string(name)
            }
        case .dateTime:
            if number >= Self.relativeTimeLimit {
                return .date(FITFile.epoch.addingTimeInterval(Double(number)))
            }
        case .localDateTime:
            if number >= Self.relativeTimeLimit {
                return .localDate(FITFile.epoch.addingTimeInterval(Double(number)))
            }
        case .bool:
            return .bool(number != 0)
        case .base:
            break
        }
        if unscaled {
            return .int(number)
        }
        return Self.scaled(Double(number), definition)
    }

    static func scaled(_ number: Double, _ definition: Definition) -> FITValue {
        .double(number / definition.scale - definition.offset)
    }

    static func plain(_ value: FITRawValue) -> FITValue {
        switch value {
        case .int(let number): return .int(number)
        case .double(let number): return .double(number)
        case .string(let text): return .string(text)
        case .bytes(let bytes): return .bytes(bytes)
        case .array(let items): return .array(items.map { $0.map(plain) })
        }
    }

    func developer(_ raw: FITRawMessage) -> [FITField] {
        raw.developerFields.map { field in
            let key = FITDeveloperFieldDescription.Key(developerDataIndex: field.developerDataIndex, number: field.number)
            let description = developerFields[key]
            let definition = Definition(
                name: description?.name ?? "developer_\(field.developerDataIndex)_\(field.number)",
                type: .base(description?.baseType ?? .byte),
                scale: description?.scale ?? 1,
                offset: description?.offset ?? 0,
                units: description?.units,
                components: []
            )
            let (value, units) = convert(field.value, definition)
            return FITField(number: field.number, name: definition.name, value: value, units: units, isDeveloperField: true)
        }
    }
}
