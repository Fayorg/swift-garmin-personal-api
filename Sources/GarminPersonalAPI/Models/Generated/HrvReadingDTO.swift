import Foundation

public struct HrvReadingDTO: Codable, Sendable, Hashable {
    public var hrvValue: Int?
    public var readingTimeGMT: String?
    public var readingTimeLocal: String?

    public init(
        hrvValue: Int? = nil,
        readingTimeGMT: String? = nil,
        readingTimeLocal: String? = nil
    ) {
        self.hrvValue = hrvValue
        self.readingTimeGMT = readingTimeGMT
        self.readingTimeLocal = readingTimeLocal
    }

    enum CodingKeys: String, CodingKey {
        case hrvValue
        case readingTimeGMT
        case readingTimeLocal
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.hrvValue = container.lenient(Int.self, forKey: .hrvValue)
        self.readingTimeGMT = container.lenient(String.self, forKey: .readingTimeGMT)
        self.readingTimeLocal = container.lenient(String.self, forKey: .readingTimeLocal)
    }
}
