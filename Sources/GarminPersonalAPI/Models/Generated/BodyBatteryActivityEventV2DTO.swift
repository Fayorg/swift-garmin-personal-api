import Foundation

public struct BodyBatteryActivityEventV2DTO: Codable, Sendable, Hashable {
    public var eventType: String?
    public var eventStartTimeGmt: String?
    public var eventStartTimeLocal: String?
    public var bodyBatteryImpact: Int?
    public var feedbackType: String?
    public var shortFeedback: String?
    public var deviceId: Int?
    public var activityName: String?
    public var activityType: String?
    public var activityId: Int?
    public var durationInMillis: Int?

    public init(
        eventType: String? = nil,
        eventStartTimeGmt: String? = nil,
        eventStartTimeLocal: String? = nil,
        bodyBatteryImpact: Int? = nil,
        feedbackType: String? = nil,
        shortFeedback: String? = nil,
        deviceId: Int? = nil,
        activityName: String? = nil,
        activityType: String? = nil,
        activityId: Int? = nil,
        durationInMillis: Int? = nil
    ) {
        self.eventType = eventType
        self.eventStartTimeGmt = eventStartTimeGmt
        self.eventStartTimeLocal = eventStartTimeLocal
        self.bodyBatteryImpact = bodyBatteryImpact
        self.feedbackType = feedbackType
        self.shortFeedback = shortFeedback
        self.deviceId = deviceId
        self.activityName = activityName
        self.activityType = activityType
        self.activityId = activityId
        self.durationInMillis = durationInMillis
    }

    enum CodingKeys: String, CodingKey {
        case eventType
        case eventStartTimeGmt
        case eventStartTimeLocal
        case bodyBatteryImpact
        case feedbackType
        case shortFeedback
        case deviceId
        case activityName
        case activityType
        case activityId
        case durationInMillis
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.eventType = container.lenient(String.self, forKey: .eventType)
        self.eventStartTimeGmt = container.lenient(String.self, forKey: .eventStartTimeGmt)
        self.eventStartTimeLocal = container.lenient(String.self, forKey: .eventStartTimeLocal)
        self.bodyBatteryImpact = container.lenient(Int.self, forKey: .bodyBatteryImpact)
        self.feedbackType = container.lenient(String.self, forKey: .feedbackType)
        self.shortFeedback = container.lenient(String.self, forKey: .shortFeedback)
        self.deviceId = container.lenient(Int.self, forKey: .deviceId)
        self.activityName = container.lenient(String.self, forKey: .activityName)
        self.activityType = container.lenient(String.self, forKey: .activityType)
        self.activityId = container.lenient(Int.self, forKey: .activityId)
        self.durationInMillis = container.lenient(Int.self, forKey: .durationInMillis)
    }
}
