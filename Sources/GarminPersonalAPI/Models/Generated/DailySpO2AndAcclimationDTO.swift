import Foundation

public struct DailySpO2AndAcclimationDTO: Codable, Sendable, Hashable {
    public var userProfilePK: Int?
    public var calendarDate: String?
    public var startTimestampGMT: String?
    public var endTimestampGMT: String?
    public var startTimestampLocal: String?
    public var endTimestampLocal: String?
    public var sleepStartTimestampGMT: String?
    public var sleepEndTimestampGMT: String?
    public var sleepStartTimestampLocal: String?
    public var sleepEndTimestampLocal: String?
    public var tomorrowSleepStartTimestampGMT: String?
    public var tomorrowSleepEndTimestampGMT: String?
    public var tomorrowSleepStartTimestampLocal: String?
    public var tomorrowSleepEndTimestampLocal: String?
    public var averageSpO2: Double?
    public var lowestSpO2: Int?
    public var lastSevenDaysAvgSpO2: Double?
    public var latestSpO2: Int?
    public var latestSpO2TimestampGMT: String?
    public var latestSpO2TimestampLocal: String?
    public var avgSleepSpO2: Double?
    public var avgTomorrowSleepSpO2: Double?
    public var spO2SingleValuesDescriptorList: [SPO2ValueDescriptorDTO]?
    public var spO2SingleValues: [[JSONValue]]?
    public var spO2HourlyAveragesDescriptorList: [SPO2AcclimationValueDescriptorDTO]?
    public var spO2HourlyAverages: [[JSONValue]]?
    public var monitoringEnvironmentValuesDescriptorList: [MonitoringEnvironmentValueDescriptorDTO]?
    public var monitoringEnvironmentValues: [[JSONValue]]?

    public init(
        userProfilePK: Int? = nil,
        calendarDate: String? = nil,
        startTimestampGMT: String? = nil,
        endTimestampGMT: String? = nil,
        startTimestampLocal: String? = nil,
        endTimestampLocal: String? = nil,
        sleepStartTimestampGMT: String? = nil,
        sleepEndTimestampGMT: String? = nil,
        sleepStartTimestampLocal: String? = nil,
        sleepEndTimestampLocal: String? = nil,
        tomorrowSleepStartTimestampGMT: String? = nil,
        tomorrowSleepEndTimestampGMT: String? = nil,
        tomorrowSleepStartTimestampLocal: String? = nil,
        tomorrowSleepEndTimestampLocal: String? = nil,
        averageSpO2: Double? = nil,
        lowestSpO2: Int? = nil,
        lastSevenDaysAvgSpO2: Double? = nil,
        latestSpO2: Int? = nil,
        latestSpO2TimestampGMT: String? = nil,
        latestSpO2TimestampLocal: String? = nil,
        avgSleepSpO2: Double? = nil,
        avgTomorrowSleepSpO2: Double? = nil,
        spO2SingleValuesDescriptorList: [SPO2ValueDescriptorDTO]? = nil,
        spO2SingleValues: [[JSONValue]]? = nil,
        spO2HourlyAveragesDescriptorList: [SPO2AcclimationValueDescriptorDTO]? = nil,
        spO2HourlyAverages: [[JSONValue]]? = nil,
        monitoringEnvironmentValuesDescriptorList: [MonitoringEnvironmentValueDescriptorDTO]? = nil,
        monitoringEnvironmentValues: [[JSONValue]]? = nil
    ) {
        self.userProfilePK = userProfilePK
        self.calendarDate = calendarDate
        self.startTimestampGMT = startTimestampGMT
        self.endTimestampGMT = endTimestampGMT
        self.startTimestampLocal = startTimestampLocal
        self.endTimestampLocal = endTimestampLocal
        self.sleepStartTimestampGMT = sleepStartTimestampGMT
        self.sleepEndTimestampGMT = sleepEndTimestampGMT
        self.sleepStartTimestampLocal = sleepStartTimestampLocal
        self.sleepEndTimestampLocal = sleepEndTimestampLocal
        self.tomorrowSleepStartTimestampGMT = tomorrowSleepStartTimestampGMT
        self.tomorrowSleepEndTimestampGMT = tomorrowSleepEndTimestampGMT
        self.tomorrowSleepStartTimestampLocal = tomorrowSleepStartTimestampLocal
        self.tomorrowSleepEndTimestampLocal = tomorrowSleepEndTimestampLocal
        self.averageSpO2 = averageSpO2
        self.lowestSpO2 = lowestSpO2
        self.lastSevenDaysAvgSpO2 = lastSevenDaysAvgSpO2
        self.latestSpO2 = latestSpO2
        self.latestSpO2TimestampGMT = latestSpO2TimestampGMT
        self.latestSpO2TimestampLocal = latestSpO2TimestampLocal
        self.avgSleepSpO2 = avgSleepSpO2
        self.avgTomorrowSleepSpO2 = avgTomorrowSleepSpO2
        self.spO2SingleValuesDescriptorList = spO2SingleValuesDescriptorList
        self.spO2SingleValues = spO2SingleValues
        self.spO2HourlyAveragesDescriptorList = spO2HourlyAveragesDescriptorList
        self.spO2HourlyAverages = spO2HourlyAverages
        self.monitoringEnvironmentValuesDescriptorList = monitoringEnvironmentValuesDescriptorList
        self.monitoringEnvironmentValues = monitoringEnvironmentValues
    }

    enum CodingKeys: String, CodingKey {
        case userProfilePK
        case calendarDate
        case startTimestampGMT
        case endTimestampGMT
        case startTimestampLocal
        case endTimestampLocal
        case sleepStartTimestampGMT
        case sleepEndTimestampGMT
        case sleepStartTimestampLocal
        case sleepEndTimestampLocal
        case tomorrowSleepStartTimestampGMT
        case tomorrowSleepEndTimestampGMT
        case tomorrowSleepStartTimestampLocal
        case tomorrowSleepEndTimestampLocal
        case averageSpO2
        case lowestSpO2
        case lastSevenDaysAvgSpO2
        case latestSpO2
        case latestSpO2TimestampGMT
        case latestSpO2TimestampLocal
        case avgSleepSpO2
        case avgTomorrowSleepSpO2
        case spO2SingleValuesDescriptorList
        case spO2SingleValues
        case spO2HourlyAveragesDescriptorList
        case spO2HourlyAverages
        case monitoringEnvironmentValuesDescriptorList
        case monitoringEnvironmentValues
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userProfilePK = container.lenient(Int.self, forKey: .userProfilePK)
        self.calendarDate = container.lenient(String.self, forKey: .calendarDate)
        self.startTimestampGMT = container.lenient(String.self, forKey: .startTimestampGMT)
        self.endTimestampGMT = container.lenient(String.self, forKey: .endTimestampGMT)
        self.startTimestampLocal = container.lenient(String.self, forKey: .startTimestampLocal)
        self.endTimestampLocal = container.lenient(String.self, forKey: .endTimestampLocal)
        self.sleepStartTimestampGMT = container.lenient(String.self, forKey: .sleepStartTimestampGMT)
        self.sleepEndTimestampGMT = container.lenient(String.self, forKey: .sleepEndTimestampGMT)
        self.sleepStartTimestampLocal = container.lenient(String.self, forKey: .sleepStartTimestampLocal)
        self.sleepEndTimestampLocal = container.lenient(String.self, forKey: .sleepEndTimestampLocal)
        self.tomorrowSleepStartTimestampGMT = container.lenient(String.self, forKey: .tomorrowSleepStartTimestampGMT)
        self.tomorrowSleepEndTimestampGMT = container.lenient(String.self, forKey: .tomorrowSleepEndTimestampGMT)
        self.tomorrowSleepStartTimestampLocal = container.lenient(String.self, forKey: .tomorrowSleepStartTimestampLocal)
        self.tomorrowSleepEndTimestampLocal = container.lenient(String.self, forKey: .tomorrowSleepEndTimestampLocal)
        self.averageSpO2 = container.lenient(Double.self, forKey: .averageSpO2)
        self.lowestSpO2 = container.lenient(Int.self, forKey: .lowestSpO2)
        self.lastSevenDaysAvgSpO2 = container.lenient(Double.self, forKey: .lastSevenDaysAvgSpO2)
        self.latestSpO2 = container.lenient(Int.self, forKey: .latestSpO2)
        self.latestSpO2TimestampGMT = container.lenient(String.self, forKey: .latestSpO2TimestampGMT)
        self.latestSpO2TimestampLocal = container.lenient(String.self, forKey: .latestSpO2TimestampLocal)
        self.avgSleepSpO2 = container.lenient(Double.self, forKey: .avgSleepSpO2)
        self.avgTomorrowSleepSpO2 = container.lenient(Double.self, forKey: .avgTomorrowSleepSpO2)
        self.spO2SingleValuesDescriptorList = container.lenientArray(SPO2ValueDescriptorDTO.self, forKey: .spO2SingleValuesDescriptorList)
        self.spO2SingleValues = container.lenientArray([JSONValue].self, forKey: .spO2SingleValues)
        self.spO2HourlyAveragesDescriptorList = container.lenientArray(SPO2AcclimationValueDescriptorDTO.self, forKey: .spO2HourlyAveragesDescriptorList)
        self.spO2HourlyAverages = container.lenientArray([JSONValue].self, forKey: .spO2HourlyAverages)
        self.monitoringEnvironmentValuesDescriptorList = container.lenientArray(MonitoringEnvironmentValueDescriptorDTO.self, forKey: .monitoringEnvironmentValuesDescriptorList)
        self.monitoringEnvironmentValues = container.lenientArray([JSONValue].self, forKey: .monitoringEnvironmentValues)
    }
}
