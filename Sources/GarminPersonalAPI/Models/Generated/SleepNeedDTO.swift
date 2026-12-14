import Foundation

public struct SleepNeedDTO: Codable, Sendable, Hashable {
    public var userProfilePk: Int?
    public var calendarDate: String?
    public var deviceId: Int?
    public var timestampGmt: String?
    public var baseline: Int?
    public var actual: Int?
    public var feedback: String?
    public var trainingFeedback: String?
    public var sleepHistoryAdjustment: String?
    public var hrvAdjustment: String?
    public var napAdjustment: String?
    public var displayedForTheDay: Bool?
    public var recommendedBedtimeStartMins: Int?
    public var recommendedBedtimeEndMins: Int?
    public var preferredActivityTracker: Bool?

    public init(
        userProfilePk: Int? = nil,
        calendarDate: String? = nil,
        deviceId: Int? = nil,
        timestampGmt: String? = nil,
        baseline: Int? = nil,
        actual: Int? = nil,
        feedback: String? = nil,
        trainingFeedback: String? = nil,
        sleepHistoryAdjustment: String? = nil,
        hrvAdjustment: String? = nil,
        napAdjustment: String? = nil,
        displayedForTheDay: Bool? = nil,
        recommendedBedtimeStartMins: Int? = nil,
        recommendedBedtimeEndMins: Int? = nil,
        preferredActivityTracker: Bool? = nil
    ) {
        self.userProfilePk = userProfilePk
        self.calendarDate = calendarDate
        self.deviceId = deviceId
        self.timestampGmt = timestampGmt
        self.baseline = baseline
        self.actual = actual
        self.feedback = feedback
        self.trainingFeedback = trainingFeedback
        self.sleepHistoryAdjustment = sleepHistoryAdjustment
        self.hrvAdjustment = hrvAdjustment
        self.napAdjustment = napAdjustment
        self.displayedForTheDay = displayedForTheDay
        self.recommendedBedtimeStartMins = recommendedBedtimeStartMins
        self.recommendedBedtimeEndMins = recommendedBedtimeEndMins
        self.preferredActivityTracker = preferredActivityTracker
    }

    enum CodingKeys: String, CodingKey {
        case userProfilePk
        case calendarDate
        case deviceId
        case timestampGmt
        case baseline
        case actual
        case feedback
        case trainingFeedback
        case sleepHistoryAdjustment
        case hrvAdjustment
        case napAdjustment
        case displayedForTheDay
        case recommendedBedtimeStartMins
        case recommendedBedtimeEndMins
        case preferredActivityTracker
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userProfilePk = container.lenient(Int.self, forKey: .userProfilePk)
        self.calendarDate = container.lenient(String.self, forKey: .calendarDate)
        self.deviceId = container.lenient(Int.self, forKey: .deviceId)
        self.timestampGmt = container.lenient(String.self, forKey: .timestampGmt)
        self.baseline = container.lenient(Int.self, forKey: .baseline)
        self.actual = container.lenient(Int.self, forKey: .actual)
        self.feedback = container.lenient(String.self, forKey: .feedback)
        self.trainingFeedback = container.lenient(String.self, forKey: .trainingFeedback)
        self.sleepHistoryAdjustment = container.lenient(String.self, forKey: .sleepHistoryAdjustment)
        self.hrvAdjustment = container.lenient(String.self, forKey: .hrvAdjustment)
        self.napAdjustment = container.lenient(String.self, forKey: .napAdjustment)
        self.displayedForTheDay = container.lenient(Bool.self, forKey: .displayedForTheDay)
        self.recommendedBedtimeStartMins = container.lenient(Int.self, forKey: .recommendedBedtimeStartMins)
        self.recommendedBedtimeEndMins = container.lenient(Int.self, forKey: .recommendedBedtimeEndMins)
        self.preferredActivityTracker = container.lenient(Bool.self, forKey: .preferredActivityTracker)
    }
}
