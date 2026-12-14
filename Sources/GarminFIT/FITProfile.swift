import Foundation

public struct FITProfile: Sendable {
    public final class EnumTable: Sendable {
        public let name: String
        public let values: [Int64: String]

        public init(_ name: String, _ values: [Int64: String]) {
            self.name = name
            self.values = values
        }
    }

    public enum ValueType: Sendable {
        case base(FITBaseType)
        case enumeration(EnumTable)
        case dateTime
        case localDateTime
        case bool
    }

    public struct Component: Sendable {
        public let fieldNumber: UInt8
        public let bits: Int
        public let scale: Double
        public let offset: Double
        public let units: String?
        public let accumulate: Bool

        public init(_ fieldNumber: UInt8, bits: Int, scale: Double = 1, offset: Double = 0, units: String? = nil, accumulate: Bool = false) {
            self.fieldNumber = fieldNumber
            self.bits = bits
            self.scale = scale
            self.offset = offset
            self.units = units
            self.accumulate = accumulate
        }
    }

    public struct Reference: Sendable {
        public let fieldNumber: UInt8
        public let value: Int64

        public init(_ fieldNumber: UInt8, _ value: Int64) {
            self.fieldNumber = fieldNumber
            self.value = value
        }
    }

    public struct Subfield: Sendable {
        public let name: String
        public let type: ValueType
        public let scale: Double
        public let offset: Double
        public let units: String?
        public let components: [Component]
        public let references: [Reference]

        public init(_ name: String, _ type: ValueType, scale: Double = 1, offset: Double = 0, units: String? = nil, components: [Component] = [], references: [Reference]) {
            self.name = name
            self.type = type
            self.scale = scale
            self.offset = offset
            self.units = units
            self.components = components
            self.references = references
        }
    }

    public struct Field: Sendable {
        public let number: UInt8
        public let name: String
        public let type: ValueType
        public let isArray: Bool
        public let scale: Double
        public let offset: Double
        public let units: String?
        public let components: [Component]
        public let subfields: [Subfield]

        public init(_ number: UInt8, _ name: String, _ type: ValueType, array: Bool = false, scale: Double = 1, offset: Double = 0, units: String? = nil, components: [Component] = [], subfields: [Subfield] = []) {
            self.number = number
            self.name = name
            self.type = type
            self.isArray = array
            self.scale = scale
            self.offset = offset
            self.units = units
            self.components = components
            self.subfields = subfields
        }
    }

    public final class Message: Sendable {
        public let number: UInt16
        public let name: String
        public let fields: [Field]
        let byNumber: [UInt8: Int]
        let accumulatedFields: Set<UInt8>

        public init(_ number: UInt16, _ name: String, _ fields: [Field]) {
            self.number = number
            self.name = name
            self.fields = fields
            var byNumber: [UInt8: Int] = [:]
            for (index, field) in fields.enumerated() where byNumber[field.number] == nil {
                byNumber[field.number] = index
            }
            self.byNumber = byNumber
            let components = fields.flatMap { $0.components + $0.subfields.flatMap(\.components) }
            self.accumulatedFields = Set(components.filter(\.accumulate).map(\.fieldNumber))
        }

        public func field(_ number: UInt8) -> Field? {
            byNumber[number].map { fields[$0] }
        }

        public func field(named name: String) -> Field? {
            fields.first { $0.name == name }
        }
    }

    public let version: String
    let lookup: @Sendable (UInt16) -> Message?
    let enumLookup: @Sendable (String) -> EnumTable?

    public init(version: String, messages: [Message], enums: [EnumTable] = []) {
        let byNumber = Dictionary(messages.map { ($0.number, $0) }, uniquingKeysWith: { first, _ in first })
        let byName = Dictionary(enums.map { ($0.name, $0) }, uniquingKeysWith: { first, _ in first })
        self.version = version
        self.lookup = { byNumber[$0] }
        self.enumLookup = { byName[$0] }
    }

    init(version: String, lookup: @escaping @Sendable (UInt16) -> Message?, enumLookup: @escaping @Sendable (String) -> EnumTable?) {
        self.version = version
        self.lookup = lookup
        self.enumLookup = enumLookup
    }

    public func message(_ number: UInt16) -> Message? {
        lookup(number)
    }

    public func enumeration(_ name: String) -> EnumTable? {
        enumLookup(name)
    }

    public func name(of value: Int64, in type: String) -> String? {
        enumLookup(type)?.values[value]
    }
}
