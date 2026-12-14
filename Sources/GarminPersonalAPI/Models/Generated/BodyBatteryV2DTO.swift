import Foundation

public struct BodyBatteryV2DTO: Codable, Sendable, Hashable {
    public var minValue: Int?
    public var maxValue: Int?
    public var chargedValue: Int?
    public var drainedValue: Int?
    public var latestValue: Int?
    public var endOfDayValue: Int?
    public var featureVersion: String?
    public var dynamicFeedbackEvent: BodyBatteryDynamicFeedbackEventDTO?
    public var endOfDayDynamicFeedbackEvent: BodyBatteryDynamicFeedbackEventDTO?
    public var activityEvents: [BodyBatteryActivityEventV2DTO]?

    public init(
        minValue: Int? = nil,
        maxValue: Int? = nil,
        chargedValue: Int? = nil,
        drainedValue: Int? = nil,
        latestValue: Int? = nil,
        endOfDayValue: Int? = nil,
        featureVersion: String? = nil,
        dynamicFeedbackEvent: BodyBatteryDynamicFeedbackEventDTO? = nil,
        endOfDayDynamicFeedbackEvent: BodyBatteryDynamicFeedbackEventDTO? = nil,
        activityEvents: [BodyBatteryActivityEventV2DTO]? = nil
    ) {
        self.minValue = minValue
        self.maxValue = maxValue
        self.chargedValue = chargedValue
        self.drainedValue = drainedValue
        self.latestValue = latestValue
        self.endOfDayValue = endOfDayValue
        self.featureVersion = featureVersion
        self.dynamicFeedbackEvent = dynamicFeedbackEvent
        self.endOfDayDynamicFeedbackEvent = endOfDayDynamicFeedbackEvent
        self.activityEvents = activityEvents
    }

    enum CodingKeys: String, CodingKey {
        case minValue
        case maxValue
        case chargedValue
        case drainedValue
        case latestValue
        case endOfDayValue
        case featureVersion
        case dynamicFeedbackEvent
        case endOfDayDynamicFeedbackEvent
        case activityEvents
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.minValue = container.lenient(Int.self, forKey: .minValue)
        self.maxValue = container.lenient(Int.self, forKey: .maxValue)
        self.chargedValue = container.lenient(Int.self, forKey: .chargedValue)
        self.drainedValue = container.lenient(Int.self, forKey: .drainedValue)
        self.latestValue = container.lenient(Int.self, forKey: .latestValue)
        self.endOfDayValue = container.lenient(Int.self, forKey: .endOfDayValue)
        self.featureVersion = container.lenient(String.self, forKey: .featureVersion)
        self.dynamicFeedbackEvent = container.lenient(BodyBatteryDynamicFeedbackEventDTO.self, forKey: .dynamicFeedbackEvent)
        self.endOfDayDynamicFeedbackEvent = container.lenient(BodyBatteryDynamicFeedbackEventDTO.self, forKey: .endOfDayDynamicFeedbackEvent)
        self.activityEvents = container.lenientArray(BodyBatteryActivityEventV2DTO.self, forKey: .activityEvents)
    }
}
