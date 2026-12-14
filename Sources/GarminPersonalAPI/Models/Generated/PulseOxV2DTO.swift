import Foundation

public struct PulseOxV2DTO: Codable, Sendable, Hashable {
    public var avgValue: Int?
    public var minValue: Int?
    public var latestValue: Int?
    public var latestTimestampGmt: String?
    public var latestTimestampLocal: String?
    public var avgAltitudeInMeters: Double?

    public init(
        avgValue: Int? = nil,
        minValue: Int? = nil,
        latestValue: Int? = nil,
        latestTimestampGmt: String? = nil,
        latestTimestampLocal: String? = nil,
        avgAltitudeInMeters: Double? = nil
    ) {
        self.avgValue = avgValue
        self.minValue = minValue
        self.latestValue = latestValue
        self.latestTimestampGmt = latestTimestampGmt
        self.latestTimestampLocal = latestTimestampLocal
        self.avgAltitudeInMeters = avgAltitudeInMeters
    }

    enum CodingKeys: String, CodingKey {
        case avgValue
        case minValue
        case latestValue
        case latestTimestampGmt
        case latestTimestampLocal
        case avgAltitudeInMeters
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.avgValue = container.lenient(Int.self, forKey: .avgValue)
        self.minValue = container.lenient(Int.self, forKey: .minValue)
        self.latestValue = container.lenient(Int.self, forKey: .latestValue)
        self.latestTimestampGmt = container.lenient(String.self, forKey: .latestTimestampGmt)
        self.latestTimestampLocal = container.lenient(String.self, forKey: .latestTimestampLocal)
        self.avgAltitudeInMeters = container.lenient(Double.self, forKey: .avgAltitudeInMeters)
    }
}
