import Foundation

public enum FITBaseType: UInt8, Sendable, Hashable, CaseIterable {
    case enumeration = 0x00
    case sint8 = 0x01
    case uint8 = 0x02
    case sint16 = 0x83
    case uint16 = 0x84
    case sint32 = 0x85
    case uint32 = 0x86
    case string = 0x07
    case float32 = 0x88
    case float64 = 0x89
    case uint8z = 0x0A
    case uint16z = 0x8B
    case uint32z = 0x8C
    case byte = 0x0D
    case sint64 = 0x8E
    case uint64 = 0x8F
    case uint64z = 0x90

    public init?(byte: UInt8) {
        let number = byte & 0x1F
        guard let match = Self.allCases.first(where: { $0.rawValue & 0x1F == number }) else {
            return nil
        }
        self = match
    }

    public init?(name: String) {
        switch name {
        case "enum": self = .enumeration
        case "sint8": self = .sint8
        case "uint8": self = .uint8
        case "sint16": self = .sint16
        case "uint16": self = .uint16
        case "sint32": self = .sint32
        case "uint32": self = .uint32
        case "string": self = .string
        case "float32": self = .float32
        case "float64": self = .float64
        case "uint8z": self = .uint8z
        case "uint16z": self = .uint16z
        case "uint32z": self = .uint32z
        case "byte": self = .byte
        case "sint64": self = .sint64
        case "uint64": self = .uint64
        case "uint64z": self = .uint64z
        case "bool": self = .enumeration
        default: return nil
        }
    }

    public var size: Int {
        switch self {
        case .enumeration, .sint8, .uint8, .string, .uint8z, .byte: return 1
        case .sint16, .uint16, .uint16z: return 2
        case .sint32, .uint32, .float32, .uint32z: return 4
        case .float64, .sint64, .uint64, .uint64z: return 8
        }
    }

    public var isSigned: Bool {
        switch self {
        case .sint8, .sint16, .sint32, .sint64: return true
        default: return false
        }
    }

    public var isFloat: Bool {
        self == .float32 || self == .float64
    }

    var invalidBits: UInt64 {
        switch self {
        case .enumeration, .uint8, .byte: return 0xFF
        case .sint8: return 0x7F
        case .sint16: return 0x7FFF
        case .uint16: return 0xFFFF
        case .sint32: return 0x7FFF_FFFF
        case .uint32, .float32: return 0xFFFF_FFFF
        case .float64, .uint64: return 0xFFFF_FFFF_FFFF_FFFF
        case .sint64: return 0x7FFF_FFFF_FFFF_FFFF
        case .string, .uint8z, .uint16z, .uint32z, .uint64z: return 0
        }
    }
}
