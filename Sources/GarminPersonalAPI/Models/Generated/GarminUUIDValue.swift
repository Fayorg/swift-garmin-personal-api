import Foundation

public struct GarminUUIDValue: Codable, Sendable, Hashable {
    public var uuid: String?

    public init(
        uuid: String? = nil
    ) {
        self.uuid = uuid
    }

    enum CodingKeys: String, CodingKey {
        case uuid
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.uuid = container.lenient(String.self, forKey: .uuid)
    }
}
