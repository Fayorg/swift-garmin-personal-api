import Foundation

public struct SimpleActivityTypeDTO: Codable, Sendable, Hashable {
    public var key: String?
    public var parent: String?

    public init(
        key: String? = nil,
        parent: String? = nil
    ) {
        self.key = key
        self.parent = parent
    }

    enum CodingKeys: String, CodingKey {
        case key
        case parent
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.key = container.lenient(String.self, forKey: .key)
        self.parent = container.lenient(String.self, forKey: .parent)
    }
}
