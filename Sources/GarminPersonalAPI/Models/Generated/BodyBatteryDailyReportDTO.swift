import Foundation

public struct BodyBatteryDailyReportDTO: Codable, Sendable, Hashable {
    public var date: String?
    public var charged: Int?
    public var drained: Int?
    public var startTimestampGMT: String?
    public var endTimestampGMT: String?
    public var startTimestampLocal: String?
    public var endTimestampLocal: String?
    public var bodyBatteryValuesArray: [[JSONValue]]?
    public var bodyBatteryValueDescriptorDTOList: [BodyBatteryValueDescriptorDTO]?
    public var bodyBatteryDynamicFeedbackEvent: BodyBatteryDynamicFeedbackEventDTO?
    public var bodyBatteryActivityEvent: [BodyBatteryActivityEventDTO]?
    public var endOfDayBodyBatteryDynamicFeedbackEvent: BodyBatteryDynamicFeedbackEventDTO?

    public init(
        date: String? = nil,
        charged: Int? = nil,
        drained: Int? = nil,
        startTimestampGMT: String? = nil,
        endTimestampGMT: String? = nil,
        startTimestampLocal: String? = nil,
        endTimestampLocal: String? = nil,
        bodyBatteryValuesArray: [[JSONValue]]? = nil,
        bodyBatteryValueDescriptorDTOList: [BodyBatteryValueDescriptorDTO]? = nil,
        bodyBatteryDynamicFeedbackEvent: BodyBatteryDynamicFeedbackEventDTO? = nil,
        bodyBatteryActivityEvent: [BodyBatteryActivityEventDTO]? = nil,
        endOfDayBodyBatteryDynamicFeedbackEvent: BodyBatteryDynamicFeedbackEventDTO? = nil
    ) {
        self.date = date
        self.charged = charged
        self.drained = drained
        self.startTimestampGMT = startTimestampGMT
        self.endTimestampGMT = endTimestampGMT
        self.startTimestampLocal = startTimestampLocal
        self.endTimestampLocal = endTimestampLocal
        self.bodyBatteryValuesArray = bodyBatteryValuesArray
        self.bodyBatteryValueDescriptorDTOList = bodyBatteryValueDescriptorDTOList
        self.bodyBatteryDynamicFeedbackEvent = bodyBatteryDynamicFeedbackEvent
        self.bodyBatteryActivityEvent = bodyBatteryActivityEvent
        self.endOfDayBodyBatteryDynamicFeedbackEvent = endOfDayBodyBatteryDynamicFeedbackEvent
    }

    enum CodingKeys: String, CodingKey {
        case date
        case charged
        case drained
        case startTimestampGMT
        case endTimestampGMT
        case startTimestampLocal
        case endTimestampLocal
        case bodyBatteryValuesArray
        case bodyBatteryValueDescriptorDTOList
        case bodyBatteryDynamicFeedbackEvent
        case bodyBatteryActivityEvent
        case endOfDayBodyBatteryDynamicFeedbackEvent
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.date = container.lenient(String.self, forKey: .date)
        self.charged = container.lenient(Int.self, forKey: .charged)
        self.drained = container.lenient(Int.self, forKey: .drained)
        self.startTimestampGMT = container.lenient(String.self, forKey: .startTimestampGMT)
        self.endTimestampGMT = container.lenient(String.self, forKey: .endTimestampGMT)
        self.startTimestampLocal = container.lenient(String.self, forKey: .startTimestampLocal)
        self.endTimestampLocal = container.lenient(String.self, forKey: .endTimestampLocal)
        self.bodyBatteryValuesArray = container.lenientArray([JSONValue].self, forKey: .bodyBatteryValuesArray)
        self.bodyBatteryValueDescriptorDTOList = container.lenientArray(BodyBatteryValueDescriptorDTO.self, forKey: .bodyBatteryValueDescriptorDTOList)
        self.bodyBatteryDynamicFeedbackEvent = container.lenient(BodyBatteryDynamicFeedbackEventDTO.self, forKey: .bodyBatteryDynamicFeedbackEvent)
        self.bodyBatteryActivityEvent = container.lenientArray(BodyBatteryActivityEventDTO.self, forKey: .bodyBatteryActivityEvent)
        self.endOfDayBodyBatteryDynamicFeedbackEvent = container.lenient(BodyBatteryDynamicFeedbackEventDTO.self, forKey: .endOfDayBodyBatteryDynamicFeedbackEvent)
    }
}
