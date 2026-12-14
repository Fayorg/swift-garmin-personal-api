import Foundation

public struct ApplicationFormatDTO: Codable, Sendable, Hashable {
    public var formatId: Int?
    public var formatKey: String?

    public init(
        formatId: Int? = nil,
        formatKey: String? = nil
    ) {
        self.formatId = formatId
        self.formatKey = formatKey
    }

    enum CodingKeys: String, CodingKey {
        case formatId
        case formatKey
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.formatId = container.lenient(Int.self, forKey: .formatId)
        self.formatKey = container.lenient(String.self, forKey: .formatKey)
    }
}
