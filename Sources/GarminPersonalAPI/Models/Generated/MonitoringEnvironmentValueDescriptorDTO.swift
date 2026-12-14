import Foundation

public struct MonitoringEnvironmentValueDescriptorDTO: Codable, Sendable, Hashable {
    public var monEnvValueDescIndex: Int?
    public var monEnvValueDescKey: String?

    public init(
        monEnvValueDescIndex: Int? = nil,
        monEnvValueDescKey: String? = nil
    ) {
        self.monEnvValueDescIndex = monEnvValueDescIndex
        self.monEnvValueDescKey = monEnvValueDescKey
    }

    enum CodingKeys: String, CodingKey {
        case monEnvValueDescIndex
        case monEnvValueDescKey
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.monEnvValueDescIndex = container.lenient(Int.self, forKey: .monEnvValueDescIndex)
        self.monEnvValueDescKey = container.lenient(String.self, forKey: .monEnvValueDescKey)
    }
}
