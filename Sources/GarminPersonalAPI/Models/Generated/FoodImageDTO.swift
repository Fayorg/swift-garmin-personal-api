import Foundation

public struct FoodImageDTO: Codable, Sendable, Hashable {
    public var imageType: String?
    public var imageUrl: String?

    public init(
        imageType: String? = nil,
        imageUrl: String? = nil
    ) {
        self.imageType = imageType
        self.imageUrl = imageUrl
    }

    enum CodingKeys: String, CodingKey {
        case imageType
        case imageUrl
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.imageType = container.lenient(String.self, forKey: .imageType)
        self.imageUrl = container.lenient(String.self, forKey: .imageUrl)
    }
}
