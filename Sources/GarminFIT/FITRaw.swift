import Foundation

public enum FITError: Error, Sendable, Hashable, CustomStringConvertible {
    case notFIT
    case zip(String)

    public var description: String {
        switch self {
        case .notFIT: return "Not a FIT file."
        case .zip(let reason): return "Could not read the zip archive: \(reason)."
        }
    }
}

public enum FITIssue: Sendable, Hashable, CustomStringConvertible {
    case headerCRCMismatch
    case fileCRCMismatch
    case truncated(offset: Int)
    case undefinedLocalMessage(localType: Int, offset: Int)
    case trailingBytes(count: Int)

    public var description: String {
        switch self {
        case .headerCRCMismatch: return "The header checksum does not match."
        case .fileCRCMismatch: return "The file checksum does not match."
        case .truncated(let offset): return "The file ends early, at byte \(offset)."
        case .undefinedLocalMessage(let localType, let offset): return "Data for undefined local message \(localType) at byte \(offset)."
        case .trailingBytes(let count): return "\(count) bytes after the last FIT file were ignored."
        }
    }
}

public struct FITHeader: Sendable, Hashable {
    public let size: Int
    public let protocolVersion: UInt8
    public let profileVersion: UInt16
    public let dataSize: Int

    public var protocolVersionString: String {
        "\(protocolVersion >> 4).\(protocolVersion & 0x0F)"
    }

    public var profileVersionString: String {
        if profileVersion > 9999 {
            return "\(profileVersion / 1000).\(String(format: "%03d", profileVersion % 1000))"
        }
        return "\(profileVersion / 100).\(String(format: "%02d", profileVersion % 100))"
    }
}

public enum FITRawValue: Sendable, Hashable {
    case int(Int64)
    case double(Double)
    case string(String)
    case bytes([UInt8])
    case array([FITRawValue?])

    public var intValue: Int64? {
        switch self {
        case .int(let value): return value
        case .double(let value): return value.isFinite && abs(value) < 9e18 ? Int64(value) : nil
        default: return nil
        }
    }

    public var doubleValue: Double? {
        switch self {
        case .int(let value): return Double(value)
        case .double(let value): return value
        default: return nil
        }
    }

    public var stringValue: String? {
        if case .string(let value) = self {
            return value
        }
        return nil
    }
}

public struct FITRawField: Sendable, Hashable {
    public let number: UInt8
    public let baseType: FITBaseType?
    public let size: Int
    public let value: FITRawValue
}

public struct FITRawDeveloperField: Sendable, Hashable {
    public let developerDataIndex: UInt8
    public let number: UInt8
    public let value: FITRawValue
}

public struct FITDeveloperFieldDescription: Sendable, Hashable {
    public struct Key: Sendable, Hashable {
        public let developerDataIndex: UInt8
        public let number: UInt8
    }

    public let developerDataIndex: UInt8
    public let number: UInt8
    public let baseType: FITBaseType?
    public let name: String?
    public let units: String?
    public let scale: Double?
    public let offset: Double?
    public let nativeMessage: UInt16?
    public let nativeField: UInt8?

    public var key: Key {
        Key(developerDataIndex: developerDataIndex, number: number)
    }
}

public struct FITRawMessage: Sendable, Hashable {
    public let globalNumber: UInt16
    public internal(set) var fields: [FITRawField]
    public internal(set) var developerFields: [FITRawDeveloperField]

    public func field(_ number: UInt8) -> FITRawField? {
        fields.first { $0.number == number }
    }
}

public struct FITRawFile: Sendable {
    public internal(set) var headers: [FITHeader] = []
    public internal(set) var messages: [FITRawMessage] = []
    public internal(set) var issues: [FITIssue] = []
    public internal(set) var developerFields: [FITDeveloperFieldDescription.Key: FITDeveloperFieldDescription] = [:]

    public init(data: Data) throws {
        var decoder = FITDecoder(bytes: [UInt8](data))
        self = try decoder.decode()
    }

    init() {}
}
