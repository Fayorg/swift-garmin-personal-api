import Foundation

public struct UnitDTO: Codable, Sendable, Hashable {
    public var unitKey: String?

    public init(
        unitKey: String? = nil
    ) {
        self.unitKey = unitKey
    }

    enum CodingKeys: String, CodingKey {
        case unitKey
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.unitKey = container.lenient(String.self, forKey: .unitKey)
    }
}
