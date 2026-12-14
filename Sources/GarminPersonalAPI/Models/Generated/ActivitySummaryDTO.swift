import Foundation

public struct ActivitySummaryDTO: Codable, Sendable, Hashable {
    public var activityId: Int?
    public var activityUUID: GarminUUIDValue?
    public var activityName: String?
    public var description: String?
    public var userProfileId: Int?
    public var parentId: Int?
    public var parentName: String?
    public var isMultiSportParent: Bool?
    public var activityTypeDTO: ActivityTypeDTO?
    public var eventTypeDTO: EventTypeDTO?
    public var accessControlRuleDTO: AccessControlRuleDTO?
    public var timeZoneUnitDTO: TimeZoneUnitDTO?
    public var metadataDTO: MetadataDTO?
    public var summaryDTO: SummaryDTO?
    public var locationName: String?
    public var diveInfo: DiveInfoDTO?
    public var splitSummaries: [SplitSummaryDTO]?
    public var videoGameInfo: VideoGameInfoDTO?
    public var deviceDisplayUnitsDTO: DeviceDisplayUnitsDTO?

    public init(
        activityId: Int? = nil,
        activityUUID: GarminUUIDValue? = nil,
        activityName: String? = nil,
        description: String? = nil,
        userProfileId: Int? = nil,
        parentId: Int? = nil,
        parentName: String? = nil,
        isMultiSportParent: Bool? = nil,
        activityTypeDTO: ActivityTypeDTO? = nil,
        eventTypeDTO: EventTypeDTO? = nil,
        accessControlRuleDTO: AccessControlRuleDTO? = nil,
        timeZoneUnitDTO: TimeZoneUnitDTO? = nil,
        metadataDTO: MetadataDTO? = nil,
        summaryDTO: SummaryDTO? = nil,
        locationName: String? = nil,
        diveInfo: DiveInfoDTO? = nil,
        splitSummaries: [SplitSummaryDTO]? = nil,
        videoGameInfo: VideoGameInfoDTO? = nil,
        deviceDisplayUnitsDTO: DeviceDisplayUnitsDTO? = nil
    ) {
        self.activityId = activityId
        self.activityUUID = activityUUID
        self.activityName = activityName
        self.description = description
        self.userProfileId = userProfileId
        self.parentId = parentId
        self.parentName = parentName
        self.isMultiSportParent = isMultiSportParent
        self.activityTypeDTO = activityTypeDTO
        self.eventTypeDTO = eventTypeDTO
        self.accessControlRuleDTO = accessControlRuleDTO
        self.timeZoneUnitDTO = timeZoneUnitDTO
        self.metadataDTO = metadataDTO
        self.summaryDTO = summaryDTO
        self.locationName = locationName
        self.diveInfo = diveInfo
        self.splitSummaries = splitSummaries
        self.videoGameInfo = videoGameInfo
        self.deviceDisplayUnitsDTO = deviceDisplayUnitsDTO
    }

    enum CodingKeys: String, CodingKey {
        case activityId
        case activityUUID
        case activityName
        case description
        case userProfileId
        case parentId
        case parentName
        case isMultiSportParent
        case activityTypeDTO
        case eventTypeDTO
        case accessControlRuleDTO
        case timeZoneUnitDTO
        case metadataDTO
        case summaryDTO
        case locationName
        case diveInfo
        case splitSummaries
        case videoGameInfo
        case deviceDisplayUnitsDTO
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.activityId = container.lenient(Int.self, forKey: .activityId)
        self.activityUUID = container.lenient(GarminUUIDValue.self, forKey: .activityUUID)
        self.activityName = container.lenient(String.self, forKey: .activityName)
        self.description = container.lenient(String.self, forKey: .description)
        self.userProfileId = container.lenient(Int.self, forKey: .userProfileId)
        self.parentId = container.lenient(Int.self, forKey: .parentId)
        self.parentName = container.lenient(String.self, forKey: .parentName)
        self.isMultiSportParent = container.lenient(Bool.self, forKey: .isMultiSportParent)
        self.activityTypeDTO = container.lenient(ActivityTypeDTO.self, forKey: .activityTypeDTO)
        self.eventTypeDTO = container.lenient(EventTypeDTO.self, forKey: .eventTypeDTO)
        self.accessControlRuleDTO = container.lenient(AccessControlRuleDTO.self, forKey: .accessControlRuleDTO)
        self.timeZoneUnitDTO = container.lenient(TimeZoneUnitDTO.self, forKey: .timeZoneUnitDTO)
        self.metadataDTO = container.lenient(MetadataDTO.self, forKey: .metadataDTO)
        self.summaryDTO = container.lenient(SummaryDTO.self, forKey: .summaryDTO)
        self.locationName = container.lenient(String.self, forKey: .locationName)
        self.diveInfo = container.lenient(DiveInfoDTO.self, forKey: .diveInfo)
        self.splitSummaries = container.lenientArray(SplitSummaryDTO.self, forKey: .splitSummaries)
        self.videoGameInfo = container.lenient(VideoGameInfoDTO.self, forKey: .videoGameInfo)
        self.deviceDisplayUnitsDTO = container.lenient(DeviceDisplayUnitsDTO.self, forKey: .deviceDisplayUnitsDTO)
    }
}
