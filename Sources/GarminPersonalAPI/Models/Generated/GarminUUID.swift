import Foundation

public struct GarminUUID: Codable, Sendable, Hashable {
    public var leastSignificantBits: Int?
    public var mostSignificantBits: Int?
    public var baseUUID: String?

    public init(
        leastSignificantBits: Int? = nil,
        mostSignificantBits: Int? = nil,
        baseUUID: String? = nil
    ) {
        self.leastSignificantBits = leastSignificantBits
        self.mostSignificantBits = mostSignificantBits
        self.baseUUID = baseUUID
    }

    enum CodingKeys: String, CodingKey {
        case leastSignificantBits
        case mostSignificantBits
        case baseUUID
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.leastSignificantBits = container.lenient(Int.self, forKey: .leastSignificantBits)
        self.mostSignificantBits = container.lenient(Int.self, forKey: .mostSignificantBits)
        self.baseUUID = container.lenient(String.self, forKey: .baseUUID)
    }
}
