import Foundation

public struct SPO2ValueDescriptorDTO: Codable, Sendable, Hashable {
    public var spo2ValueDescriptorIndex: Int?
    public var spo2ValueDescriptorKey: String?

    public init(
        spo2ValueDescriptorIndex: Int? = nil,
        spo2ValueDescriptorKey: String? = nil
    ) {
        self.spo2ValueDescriptorIndex = spo2ValueDescriptorIndex
        self.spo2ValueDescriptorKey = spo2ValueDescriptorKey
    }

    enum CodingKeys: String, CodingKey {
        case spo2ValueDescriptorIndex
        case spo2ValueDescriptorKey
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.spo2ValueDescriptorIndex = container.lenient(Int.self, forKey: .spo2ValueDescriptorIndex)
        self.spo2ValueDescriptorKey = container.lenient(String.self, forKey: .spo2ValueDescriptorKey)
    }
}
