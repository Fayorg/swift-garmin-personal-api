import Foundation

public struct BodyBatteryDynamicFeedbackEventDTO: Codable, Sendable, Hashable {
    public var eventTimestampGmt: String?
    public var bodyBatteryLevel: String?
    public var feedbackShortType: String?
    public var feedbackLongType: String?

    public init(
        eventTimestampGmt: String? = nil,
        bodyBatteryLevel: String? = nil,
        feedbackShortType: String? = nil,
        feedbackLongType: String? = nil
    ) {
        self.eventTimestampGmt = eventTimestampGmt
        self.bodyBatteryLevel = bodyBatteryLevel
        self.feedbackShortType = feedbackShortType
        self.feedbackLongType = feedbackLongType
    }

    enum CodingKeys: String, CodingKey {
        case eventTimestampGmt
        case bodyBatteryLevel
        case feedbackShortType
        case feedbackLongType
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.eventTimestampGmt = container.lenient(String.self, forKey: .eventTimestampGmt)
        self.bodyBatteryLevel = container.lenient(String.self, forKey: .bodyBatteryLevel)
        self.feedbackShortType = container.lenient(String.self, forKey: .feedbackShortType)
        self.feedbackLongType = container.lenient(String.self, forKey: .feedbackLongType)
    }
}
