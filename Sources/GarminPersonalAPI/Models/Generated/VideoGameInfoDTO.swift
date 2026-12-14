import Foundation

public struct VideoGameInfoDTO: Codable, Sendable, Hashable {
    public var name: String?
    public var type: String?

    public init(
        name: String? = nil,
        type: String? = nil
    ) {
        self.name = name
        self.type = type
    }

    enum CodingKeys: String, CodingKey {
        case name
        case type
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = container.lenient(String.self, forKey: .name)
        self.type = container.lenient(String.self, forKey: .type)
    }
}
