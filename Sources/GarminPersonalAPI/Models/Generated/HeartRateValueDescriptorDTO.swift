import Foundation

public struct HeartRateValueDescriptorDTO: Codable, Sendable, Hashable {
    public var index: Int?
    public var key: String?

    public init(
        index: Int? = nil,
        key: String? = nil
    ) {
        self.index = index
        self.key = key
    }

    enum CodingKeys: String, CodingKey {
        case index
        case key
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.index = container.lenient(Int.self, forKey: .index)
        self.key = container.lenient(String.self, forKey: .key)
    }
}
