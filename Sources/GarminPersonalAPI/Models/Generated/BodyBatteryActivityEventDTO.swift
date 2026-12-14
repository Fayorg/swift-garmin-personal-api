import Foundation

public struct BodyBatteryActivityEventDTO: Codable, Sendable, Hashable {
    public var eventType: String?
    public var eventStartTimeGmt: String?
    public var timezoneOffset: Int?
    public var durationInMilliseconds: Int?
    public var bodyBatteryImpact: Int?
    public var feedbackType: String?
    public var shortFeedback: String?

    public init(
        eventType: String? = nil,
        eventStartTimeGmt: String? = nil,
        timezoneOffset: Int? = nil,
        durationInMilliseconds: Int? = nil,
        bodyBatteryImpact: Int? = nil,
        feedbackType: String? = nil,
        shortFeedback: String? = nil
    ) {
        self.eventType = eventType
        self.eventStartTimeGmt = eventStartTimeGmt
        self.timezoneOffset = timezoneOffset
        self.durationInMilliseconds = durationInMilliseconds
        self.bodyBatteryImpact = bodyBatteryImpact
        self.feedbackType = feedbackType
        self.shortFeedback = shortFeedback
    }

    enum CodingKeys: String, CodingKey {
        case eventType
        case eventStartTimeGmt
        case timezoneOffset
        case durationInMilliseconds
        case bodyBatteryImpact
        case feedbackType
        case shortFeedback
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.eventType = container.lenient(String.self, forKey: .eventType)
        self.eventStartTimeGmt = container.lenient(String.self, forKey: .eventStartTimeGmt)
        self.timezoneOffset = container.lenient(Int.self, forKey: .timezoneOffset)
        self.durationInMilliseconds = container.lenient(Int.self, forKey: .durationInMilliseconds)
        self.bodyBatteryImpact = container.lenient(Int.self, forKey: .bodyBatteryImpact)
        self.feedbackType = container.lenient(String.self, forKey: .feedbackType)
        self.shortFeedback = container.lenient(String.self, forKey: .shortFeedback)
    }
}
