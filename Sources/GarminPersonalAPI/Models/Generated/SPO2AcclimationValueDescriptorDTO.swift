import Foundation

public struct SPO2AcclimationValueDescriptorDTO: Codable, Sendable, Hashable {
    public var spo2ValueDescIndex: Int?
    public var spo2ValueDescKey: String?

    public init(
        spo2ValueDescIndex: Int? = nil,
        spo2ValueDescKey: String? = nil
    ) {
        self.spo2ValueDescIndex = spo2ValueDescIndex
        self.spo2ValueDescKey = spo2ValueDescKey
    }

    enum CodingKeys: String, CodingKey {
        case spo2ValueDescIndex
        case spo2ValueDescKey
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.spo2ValueDescIndex = container.lenient(Int.self, forKey: .spo2ValueDescIndex)
        self.spo2ValueDescKey = container.lenient(String.self, forKey: .spo2ValueDescKey)
    }
}
