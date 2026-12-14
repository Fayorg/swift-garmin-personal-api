import Foundation

public struct WellnessChronologyV2DTO: Codable, Sendable, Hashable {
    public var startTimestampGmt: String?
    public var startTimestampLocal: String?
    public var endTimestampGmt: String?
    public var endTimestampLocal: String?
    public var totalDurationInMillis: Int?

    public init(
        startTimestampGmt: String? = nil,
        startTimestampLocal: String? = nil,
        endTimestampGmt: String? = nil,
        endTimestampLocal: String? = nil,
        totalDurationInMillis: Int? = nil
    ) {
        self.startTimestampGmt = startTimestampGmt
        self.startTimestampLocal = startTimestampLocal
        self.endTimestampGmt = endTimestampGmt
        self.endTimestampLocal = endTimestampLocal
        self.totalDurationInMillis = totalDurationInMillis
    }

    enum CodingKeys: String, CodingKey {
        case startTimestampGmt
        case startTimestampLocal
        case endTimestampGmt
        case endTimestampLocal
        case totalDurationInMillis
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.startTimestampGmt = container.lenient(String.self, forKey: .startTimestampGmt)
        self.startTimestampLocal = container.lenient(String.self, forKey: .startTimestampLocal)
        self.endTimestampGmt = container.lenient(String.self, forKey: .endTimestampGmt)
        self.endTimestampLocal = container.lenient(String.self, forKey: .endTimestampLocal)
        self.totalDurationInMillis = container.lenient(Int.self, forKey: .totalDurationInMillis)
    }
}
