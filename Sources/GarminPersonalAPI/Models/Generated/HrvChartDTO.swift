import Foundation

public struct HrvChartDTO: Codable, Sendable, Hashable {
    public var userProfilePk: Int?
    public var hrvSummary: HrvSummaryDTO?
    public var hrvReadings: [HrvReadingDTO]?
    public var startTimestampGMT: String?
    public var endTimestampGMT: String?
    public var startTimestampLocal: String?
    public var endTimestampLocal: String?
    public var sleepStartTimestampGMT: String?
    public var sleepEndTimestampGMT: String?
    public var sleepStartTimestampLocal: String?
    public var sleepEndTimestampLocal: String?

    public init(
        userProfilePk: Int? = nil,
        hrvSummary: HrvSummaryDTO? = nil,
        hrvReadings: [HrvReadingDTO]? = nil,
        startTimestampGMT: String? = nil,
        endTimestampGMT: String? = nil,
        startTimestampLocal: String? = nil,
        endTimestampLocal: String? = nil,
        sleepStartTimestampGMT: String? = nil,
        sleepEndTimestampGMT: String? = nil,
        sleepStartTimestampLocal: String? = nil,
        sleepEndTimestampLocal: String? = nil
    ) {
        self.userProfilePk = userProfilePk
        self.hrvSummary = hrvSummary
        self.hrvReadings = hrvReadings
        self.startTimestampGMT = startTimestampGMT
        self.endTimestampGMT = endTimestampGMT
        self.startTimestampLocal = startTimestampLocal
        self.endTimestampLocal = endTimestampLocal
        self.sleepStartTimestampGMT = sleepStartTimestampGMT
        self.sleepEndTimestampGMT = sleepEndTimestampGMT
        self.sleepStartTimestampLocal = sleepStartTimestampLocal
        self.sleepEndTimestampLocal = sleepEndTimestampLocal
    }

    enum CodingKeys: String, CodingKey {
        case userProfilePk
        case hrvSummary
        case hrvReadings
        case startTimestampGMT
        case endTimestampGMT
        case startTimestampLocal
        case endTimestampLocal
        case sleepStartTimestampGMT
        case sleepEndTimestampGMT
        case sleepStartTimestampLocal
        case sleepEndTimestampLocal
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userProfilePk = container.lenient(Int.self, forKey: .userProfilePk)
        self.hrvSummary = container.lenient(HrvSummaryDTO.self, forKey: .hrvSummary)
        self.hrvReadings = container.lenientArray(HrvReadingDTO.self, forKey: .hrvReadings)
        self.startTimestampGMT = container.lenient(String.self, forKey: .startTimestampGMT)
        self.endTimestampGMT = container.lenient(String.self, forKey: .endTimestampGMT)
        self.startTimestampLocal = container.lenient(String.self, forKey: .startTimestampLocal)
        self.endTimestampLocal = container.lenient(String.self, forKey: .endTimestampLocal)
        self.sleepStartTimestampGMT = container.lenient(String.self, forKey: .sleepStartTimestampGMT)
        self.sleepEndTimestampGMT = container.lenient(String.self, forKey: .sleepEndTimestampGMT)
        self.sleepStartTimestampLocal = container.lenient(String.self, forKey: .sleepStartTimestampLocal)
        self.sleepEndTimestampLocal = container.lenient(String.self, forKey: .sleepEndTimestampLocal)
    }
}
