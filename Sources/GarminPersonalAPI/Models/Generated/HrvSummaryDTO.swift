import Foundation

public struct HrvSummaryDTO: Codable, Sendable, Hashable {
    public var calendarDate: String?
    public var weeklyAvg: Int?
    public var lastNightAvg: Int?
    public var lastNight5MinHigh: Int?
    public var baseline: BaselineScoreDTO?
    public var status: String?
    public var feedbackPhrase: String?
    public var createTimeStamp: String?

    public init(
        calendarDate: String? = nil,
        weeklyAvg: Int? = nil,
        lastNightAvg: Int? = nil,
        lastNight5MinHigh: Int? = nil,
        baseline: BaselineScoreDTO? = nil,
        status: String? = nil,
        feedbackPhrase: String? = nil,
        createTimeStamp: String? = nil
    ) {
        self.calendarDate = calendarDate
        self.weeklyAvg = weeklyAvg
        self.lastNightAvg = lastNightAvg
        self.lastNight5MinHigh = lastNight5MinHigh
        self.baseline = baseline
        self.status = status
        self.feedbackPhrase = feedbackPhrase
        self.createTimeStamp = createTimeStamp
    }

    enum CodingKeys: String, CodingKey {
        case calendarDate
        case weeklyAvg
        case lastNightAvg
        case lastNight5MinHigh
        case baseline
        case status
        case feedbackPhrase
        case createTimeStamp
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.calendarDate = container.lenient(String.self, forKey: .calendarDate)
        self.weeklyAvg = container.lenient(Int.self, forKey: .weeklyAvg)
        self.lastNightAvg = container.lenient(Int.self, forKey: .lastNightAvg)
        self.lastNight5MinHigh = container.lenient(Int.self, forKey: .lastNight5MinHigh)
        self.baseline = container.lenient(BaselineScoreDTO.self, forKey: .baseline)
        self.status = container.lenient(String.self, forKey: .status)
        self.feedbackPhrase = container.lenient(String.self, forKey: .feedbackPhrase)
        self.createTimeStamp = container.lenient(String.self, forKey: .createTimeStamp)
    }
}
