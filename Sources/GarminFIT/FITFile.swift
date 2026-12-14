import Foundation

public enum FITValue: Sendable, Hashable {
    case int(Int64)
    case double(Double)
    case string(String)
    case bool(Bool)
    case date(Date)
    case localDate(Date)
    case bytes([UInt8])
    case array([FITValue?])

    public var doubleValue: Double? {
        switch self {
        case .int(let value): return Double(value)
        case .double(let value): return value
        case .bool(let value): return value ? 1 : 0
        default: return nil
        }
    }

    public var intValue: Int64? {
        switch self {
        case .int(let value): return value
        case .double(let value): return value.isFinite && abs(value) < 9e18 ? Int64(value.rounded()) : nil
        case .bool(let value): return value ? 1 : 0
        default: return nil
        }
    }

    public var stringValue: String? {
        if case .string(let value) = self {
            return value
        }
        return nil
    }

    public var dateValue: Date? {
        switch self {
        case .date(let value), .localDate(let value): return value
        default: return nil
        }
    }

    public var arrayValue: [FITValue?]? {
        if case .array(let items) = self {
            return items
        }
        return nil
    }
}

public struct FITField: Sendable, Hashable {
    public let number: UInt8
    public let name: String
    public let value: FITValue
    public let units: String?
    public let isDeveloperField: Bool

    public init(number: UInt8, name: String, value: FITValue, units: String?, isDeveloperField: Bool = false) {
        self.number = number
        self.name = name
        self.value = value
        self.units = units
        self.isDeveloperField = isDeveloperField
    }
}

public struct FITMessage: Sendable, Hashable {
    public let number: UInt16
    public let name: String?
    public let fields: [FITField]

    public init(number: UInt16, name: String?, fields: [FITField]) {
        self.number = number
        self.name = name
        self.fields = fields
    }

    public subscript(_ name: String) -> FITValue? {
        fields.first { $0.name == name }?.value
    }

    public func field(_ name: String) -> FITField? {
        fields.first { $0.name == name }
    }

    public var timestamp: Date? {
        self["timestamp"]?.dateValue
    }
}

public struct FITFile: Sendable {
    public static let epoch = Date(timeIntervalSince1970: 631_065_600)

    public let headers: [FITHeader]
    public let messages: [FITMessage]
    public let issues: [FITIssue]

    public init(data: Data, profile: FITProfile = .garmin) throws {
        try self.init(raw: FITRawFile(data: data), profile: profile)
    }

    public init(zip data: Data, profile: FITProfile = .garmin) throws {
        let fit = FITZip.isZip(data) ? try FITZip.fitEntry(in: data) : data
        try self.init(data: fit, profile: profile)
    }

    public init(raw: FITRawFile, profile: FITProfile = .garmin) {
        var semantics = FITSemantics(profile: profile, developerFields: raw.developerFields)
        headers = raw.headers
        messages = raw.messages.map { semantics.decode($0) }
        issues = raw.issues
    }

    public var header: FITHeader? {
        headers.first
    }

    public func messages(_ name: String) -> [FITMessage] {
        messages.filter { $0.name == name }
    }

    public var undocumentedMessageCounts: [UInt16: Int] {
        var counts: [UInt16: Int] = [:]
        for message in messages where message.name == nil {
            counts[message.number, default: 0] += 1
        }
        return counts
    }

    public var checksumValid: Bool {
        !issues.contains(.fileCRCMismatch) && !issues.contains(.headerCRCMismatch)
    }

    public var isComplete: Bool {
        !issues.contains {
            switch $0 {
            case .truncated, .undefinedLocalMessage: return true
            default: return false
            }
        }
    }
}
