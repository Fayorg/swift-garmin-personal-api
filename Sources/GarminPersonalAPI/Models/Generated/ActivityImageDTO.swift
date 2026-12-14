import Foundation

public struct ActivityImageDTO: Codable, Sendable, Hashable {
    public var url: String?
    public var smallUrl: String?
    public var mediumUrl: String?
    public var expirationTimestamp: Int?

    public init(
        url: String? = nil,
        smallUrl: String? = nil,
        mediumUrl: String? = nil,
        expirationTimestamp: Int? = nil
    ) {
        self.url = url
        self.smallUrl = smallUrl
        self.mediumUrl = mediumUrl
        self.expirationTimestamp = expirationTimestamp
    }

    enum CodingKeys: String, CodingKey {
        case url
        case smallUrl
        case mediumUrl
        case expirationTimestamp
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.url = container.lenient(String.self, forKey: .url)
        self.smallUrl = container.lenient(String.self, forKey: .smallUrl)
        self.mediumUrl = container.lenient(String.self, forKey: .mediumUrl)
        self.expirationTimestamp = container.lenient(Int.self, forKey: .expirationTimestamp)
    }
}
