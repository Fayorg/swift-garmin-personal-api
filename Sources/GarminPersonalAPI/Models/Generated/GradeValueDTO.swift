import Foundation

public struct GradeValueDTO: Codable, Sendable, Hashable {
    public var valueKey: String?
    public var scale: String?

    public init(
        valueKey: String? = nil,
        scale: String? = nil
    ) {
        self.valueKey = valueKey
        self.scale = scale
    }

    enum CodingKeys: String, CodingKey {
        case valueKey
        case scale
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.valueKey = container.lenient(String.self, forKey: .valueKey)
        self.scale = container.lenient(String.self, forKey: .scale)
    }
}
