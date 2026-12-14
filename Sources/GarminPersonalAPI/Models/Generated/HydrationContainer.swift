import Foundation

public struct HydrationContainer: Codable, Sendable, Hashable {
    public var name: String?
    public var volume: Int?
    public var unit: String?

    public init(
        name: String? = nil,
        volume: Int? = nil,
        unit: String? = nil
    ) {
        self.name = name
        self.volume = volume
        self.unit = unit
    }

    enum CodingKeys: String, CodingKey {
        case name
        case volume
        case unit
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = container.lenient(String.self, forKey: .name)
        self.volume = container.lenient(Int.self, forKey: .volume)
        self.unit = container.lenient(String.self, forKey: .unit)
    }
}
