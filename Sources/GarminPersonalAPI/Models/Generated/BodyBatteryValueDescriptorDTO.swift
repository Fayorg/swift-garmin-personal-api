import Foundation

public struct BodyBatteryValueDescriptorDTO: Codable, Sendable, Hashable {
    public var bodyBatteryValueDescriptorIndex: Int?
    public var bodyBatteryValueDescriptorKey: String?

    public init(
        bodyBatteryValueDescriptorIndex: Int? = nil,
        bodyBatteryValueDescriptorKey: String? = nil
    ) {
        self.bodyBatteryValueDescriptorIndex = bodyBatteryValueDescriptorIndex
        self.bodyBatteryValueDescriptorKey = bodyBatteryValueDescriptorKey
    }

    enum CodingKeys: String, CodingKey {
        case bodyBatteryValueDescriptorIndex
        case bodyBatteryValueDescriptorKey
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.bodyBatteryValueDescriptorIndex = container.lenient(Int.self, forKey: .bodyBatteryValueDescriptorIndex)
        self.bodyBatteryValueDescriptorKey = container.lenient(String.self, forKey: .bodyBatteryValueDescriptorKey)
    }
}
