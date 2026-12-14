import Foundation

public struct WellnessActivitySummaryDTO: Codable, Sendable, Hashable {
    public var userProfilePk: Int?
    public var activityUuid: GarminUUID?
    public var calendarDate: ConnectDate?
    public var rulePK: Int?
    public var activityName: String?
    public var notes: String?
    public var wellnessActivityType: String?
    public var startTimestampGMT: ConnectTimestamp?
    public var endTimestampGMT: ConnectTimestamp?
    public var startTimestampLocal: ConnectTimestamp?
    public var endTimestampLocal: ConnectTimestamp?
    public var summaryTypeDataList: [SummaryTypeDataDTO]?
    public var timeInZoneList: [TimeInZoneDTO]?
    public var deviceMetaData: DeviceMetaDataDTO?

    public init(
        userProfilePk: Int? = nil,
        activityUuid: GarminUUID? = nil,
        calendarDate: ConnectDate? = nil,
        rulePK: Int? = nil,
        activityName: String? = nil,
        notes: String? = nil,
        wellnessActivityType: String? = nil,
        startTimestampGMT: ConnectTimestamp? = nil,
        endTimestampGMT: ConnectTimestamp? = nil,
        startTimestampLocal: ConnectTimestamp? = nil,
        endTimestampLocal: ConnectTimestamp? = nil,
        summaryTypeDataList: [SummaryTypeDataDTO]? = nil,
        timeInZoneList: [TimeInZoneDTO]? = nil,
        deviceMetaData: DeviceMetaDataDTO? = nil
    ) {
        self.userProfilePk = userProfilePk
        self.activityUuid = activityUuid
        self.calendarDate = calendarDate
        self.rulePK = rulePK
        self.activityName = activityName
        self.notes = notes
        self.wellnessActivityType = wellnessActivityType
        self.startTimestampGMT = startTimestampGMT
        self.endTimestampGMT = endTimestampGMT
        self.startTimestampLocal = startTimestampLocal
        self.endTimestampLocal = endTimestampLocal
        self.summaryTypeDataList = summaryTypeDataList
        self.timeInZoneList = timeInZoneList
        self.deviceMetaData = deviceMetaData
    }

    enum CodingKeys: String, CodingKey {
        case userProfilePk
        case activityUuid
        case calendarDate
        case rulePK
        case activityName
        case notes
        case wellnessActivityType
        case startTimestampGMT
        case endTimestampGMT
        case startTimestampLocal
        case endTimestampLocal
        case summaryTypeDataList
        case timeInZoneList
        case deviceMetaData
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userProfilePk = container.lenient(Int.self, forKey: .userProfilePk)
        self.activityUuid = container.lenient(GarminUUID.self, forKey: .activityUuid)
        self.calendarDate = container.lenient(ConnectDate.self, forKey: .calendarDate)
        self.rulePK = container.lenient(Int.self, forKey: .rulePK)
        self.activityName = container.lenient(String.self, forKey: .activityName)
        self.notes = container.lenient(String.self, forKey: .notes)
        self.wellnessActivityType = container.lenient(String.self, forKey: .wellnessActivityType)
        self.startTimestampGMT = container.lenient(ConnectTimestamp.self, forKey: .startTimestampGMT)
        self.endTimestampGMT = container.lenient(ConnectTimestamp.self, forKey: .endTimestampGMT)
        self.startTimestampLocal = container.lenient(ConnectTimestamp.self, forKey: .startTimestampLocal)
        self.endTimestampLocal = container.lenient(ConnectTimestamp.self, forKey: .endTimestampLocal)
        self.summaryTypeDataList = container.lenientArray(SummaryTypeDataDTO.self, forKey: .summaryTypeDataList)
        self.timeInZoneList = container.lenientArray(TimeInZoneDTO.self, forKey: .timeInZoneList)
        self.deviceMetaData = container.lenient(DeviceMetaDataDTO.self, forKey: .deviceMetaData)
    }
}
