import Foundation

public struct RespirationV2DTO: Codable, Sendable, Hashable {
    public var avgValue: Int?
    public var maxValue: Int?
    public var minValue: Int?
    public var latestValue: Int?
    public var latestTimestampGmt: String?
    public var algorithmVersion: Int?

    public init(
        avgValue: Int? = nil,
        maxValue: Int? = nil,
        minValue: Int? = nil,
        latestValue: Int? = nil,
        latestTimestampGmt: String? = nil,
        algorithmVersion: Int? = nil
    ) {
        self.avgValue = avgValue
        self.maxValue = maxValue
        self.minValue = minValue
        self.latestValue = latestValue
        self.latestTimestampGmt = latestTimestampGmt
        self.algorithmVersion = algorithmVersion
    }

    enum CodingKeys: String, CodingKey {
        case avgValue
        case maxValue
        case minValue
        case latestValue
        case latestTimestampGmt
        case algorithmVersion
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.avgValue = container.lenient(Int.self, forKey: .avgValue)
        self.maxValue = container.lenient(Int.self, forKey: .maxValue)
        self.minValue = container.lenient(Int.self, forKey: .minValue)
        self.latestValue = container.lenient(Int.self, forKey: .latestValue)
        self.latestTimestampGmt = container.lenient(String.self, forKey: .latestTimestampGmt)
        self.algorithmVersion = container.lenient(Int.self, forKey: .algorithmVersion)
    }
}
