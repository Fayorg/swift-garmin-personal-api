import Foundation

public struct DailyHeartRateDTO: Codable, Sendable, Hashable {
    public var userProfilePK: Int?
    public var calendarDate: ConnectDate?
    public var startTimestampGMT: ConnectTimestamp?
    public var endTimestampGMT: ConnectTimestamp?
    public var startTimestampLocal: ConnectTimestamp?
    public var endTimestampLocal: ConnectTimestamp?
    public var maxHeartRate: Int?
    public var minHeartRate: Int?
    public var restingHeartRate: Int?
    public var lastSevenDaysAvgRestingHeartRate: Int?
    public var abnormalHrThresholdValue: Int?
    public var lowAbnormalHrThresholdValue: Int?
    public var abnormalHRValuesArray: [[JSONValue]]?
    public var heartRateValueDescriptors: [HeartRateValueDescriptorDTO]?
    public var heartRateValues: [[JSONValue]]?

    public init(
        userProfilePK: Int? = nil,
        calendarDate: ConnectDate? = nil,
        startTimestampGMT: ConnectTimestamp? = nil,
        endTimestampGMT: ConnectTimestamp? = nil,
        startTimestampLocal: ConnectTimestamp? = nil,
        endTimestampLocal: ConnectTimestamp? = nil,
        maxHeartRate: Int? = nil,
        minHeartRate: Int? = nil,
        restingHeartRate: Int? = nil,
        lastSevenDaysAvgRestingHeartRate: Int? = nil,
        abnormalHrThresholdValue: Int? = nil,
        lowAbnormalHrThresholdValue: Int? = nil,
        abnormalHRValuesArray: [[JSONValue]]? = nil,
        heartRateValueDescriptors: [HeartRateValueDescriptorDTO]? = nil,
        heartRateValues: [[JSONValue]]? = nil
    ) {
        self.userProfilePK = userProfilePK
        self.calendarDate = calendarDate
        self.startTimestampGMT = startTimestampGMT
        self.endTimestampGMT = endTimestampGMT
        self.startTimestampLocal = startTimestampLocal
        self.endTimestampLocal = endTimestampLocal
        self.maxHeartRate = maxHeartRate
        self.minHeartRate = minHeartRate
        self.restingHeartRate = restingHeartRate
        self.lastSevenDaysAvgRestingHeartRate = lastSevenDaysAvgRestingHeartRate
        self.abnormalHrThresholdValue = abnormalHrThresholdValue
        self.lowAbnormalHrThresholdValue = lowAbnormalHrThresholdValue
        self.abnormalHRValuesArray = abnormalHRValuesArray
        self.heartRateValueDescriptors = heartRateValueDescriptors
        self.heartRateValues = heartRateValues
    }

    enum CodingKeys: String, CodingKey {
        case userProfilePK
        case calendarDate
        case startTimestampGMT
        case endTimestampGMT
        case startTimestampLocal
        case endTimestampLocal
        case maxHeartRate
        case minHeartRate
        case restingHeartRate
        case lastSevenDaysAvgRestingHeartRate
        case abnormalHrThresholdValue
        case lowAbnormalHrThresholdValue
        case abnormalHRValuesArray
        case heartRateValueDescriptors
        case heartRateValues
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userProfilePK = container.lenient(Int.self, forKey: .userProfilePK)
        self.calendarDate = container.lenient(ConnectDate.self, forKey: .calendarDate)
        self.startTimestampGMT = container.lenient(ConnectTimestamp.self, forKey: .startTimestampGMT)
        self.endTimestampGMT = container.lenient(ConnectTimestamp.self, forKey: .endTimestampGMT)
        self.startTimestampLocal = container.lenient(ConnectTimestamp.self, forKey: .startTimestampLocal)
        self.endTimestampLocal = container.lenient(ConnectTimestamp.self, forKey: .endTimestampLocal)
        self.maxHeartRate = container.lenient(Int.self, forKey: .maxHeartRate)
        self.minHeartRate = container.lenient(Int.self, forKey: .minHeartRate)
        self.restingHeartRate = container.lenient(Int.self, forKey: .restingHeartRate)
        self.lastSevenDaysAvgRestingHeartRate = container.lenient(Int.self, forKey: .lastSevenDaysAvgRestingHeartRate)
        self.abnormalHrThresholdValue = container.lenient(Int.self, forKey: .abnormalHrThresholdValue)
        self.lowAbnormalHrThresholdValue = container.lenient(Int.self, forKey: .lowAbnormalHrThresholdValue)
        self.abnormalHRValuesArray = container.lenientArray([JSONValue].self, forKey: .abnormalHRValuesArray)
        self.heartRateValueDescriptors = container.lenientArray(HeartRateValueDescriptorDTO.self, forKey: .heartRateValueDescriptors)
        self.heartRateValues = container.lenientArray([JSONValue].self, forKey: .heartRateValues)
    }
}
