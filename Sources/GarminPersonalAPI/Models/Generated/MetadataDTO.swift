import Foundation

public struct MetadataDTO: Codable, Sendable, Hashable {
    public var isOriginal: Bool?
    public var fileFormat: ApplicationFormatDTO?
    public var lastUpdateDate: String?
    public var uploadedDate: String?
    public var videoUrl: String?
    public var userInfoDto: UserInfoDto?
    public var childIds: [Int]?
    public var childActivityTypes: [String]?
    public var sensors: [SensorInfoDTO]?
    public var activityImages: [ActivityImageDTO]?
    public var manufacturer: String?
    public var lapCount: Int?
    public var eBikeMaxAssistModes: Int?
    public var eBikeBatteryUsage: Int?
    public var eBikeBatteryRemaining: Int?
    public var eBikeAssistModeInfoDTOList: [EBikeAssistModeInfoDTO]?
    public var hasRunPowerWindData: Bool?
    public var calendarEventInfo: CalendarEventInfoDTO?
    public var isWheelchair: Bool?
    public var specializedWorkoutCategories: [String]?
    public var hasMultiDayActivities: Bool?
    public var personalRecord: Bool?
    public var gcj02: Bool?
    public var runPowerWindDataEnabled: Bool?
    public var trimmed: Bool?
    public var manualActivity: Bool?
    public var elevationCorrected: Bool?
    public var autoCalcCalories: Bool?
    public var favorite: Bool?

    public init(
        isOriginal: Bool? = nil,
        fileFormat: ApplicationFormatDTO? = nil,
        lastUpdateDate: String? = nil,
        uploadedDate: String? = nil,
        videoUrl: String? = nil,
        userInfoDto: UserInfoDto? = nil,
        childIds: [Int]? = nil,
        childActivityTypes: [String]? = nil,
        sensors: [SensorInfoDTO]? = nil,
        activityImages: [ActivityImageDTO]? = nil,
        manufacturer: String? = nil,
        lapCount: Int? = nil,
        eBikeMaxAssistModes: Int? = nil,
        eBikeBatteryUsage: Int? = nil,
        eBikeBatteryRemaining: Int? = nil,
        eBikeAssistModeInfoDTOList: [EBikeAssistModeInfoDTO]? = nil,
        hasRunPowerWindData: Bool? = nil,
        calendarEventInfo: CalendarEventInfoDTO? = nil,
        isWheelchair: Bool? = nil,
        specializedWorkoutCategories: [String]? = nil,
        hasMultiDayActivities: Bool? = nil,
        personalRecord: Bool? = nil,
        gcj02: Bool? = nil,
        runPowerWindDataEnabled: Bool? = nil,
        trimmed: Bool? = nil,
        manualActivity: Bool? = nil,
        elevationCorrected: Bool? = nil,
        autoCalcCalories: Bool? = nil,
        favorite: Bool? = nil
    ) {
        self.isOriginal = isOriginal
        self.fileFormat = fileFormat
        self.lastUpdateDate = lastUpdateDate
        self.uploadedDate = uploadedDate
        self.videoUrl = videoUrl
        self.userInfoDto = userInfoDto
        self.childIds = childIds
        self.childActivityTypes = childActivityTypes
        self.sensors = sensors
        self.activityImages = activityImages
        self.manufacturer = manufacturer
        self.lapCount = lapCount
        self.eBikeMaxAssistModes = eBikeMaxAssistModes
        self.eBikeBatteryUsage = eBikeBatteryUsage
        self.eBikeBatteryRemaining = eBikeBatteryRemaining
        self.eBikeAssistModeInfoDTOList = eBikeAssistModeInfoDTOList
        self.hasRunPowerWindData = hasRunPowerWindData
        self.calendarEventInfo = calendarEventInfo
        self.isWheelchair = isWheelchair
        self.specializedWorkoutCategories = specializedWorkoutCategories
        self.hasMultiDayActivities = hasMultiDayActivities
        self.personalRecord = personalRecord
        self.gcj02 = gcj02
        self.runPowerWindDataEnabled = runPowerWindDataEnabled
        self.trimmed = trimmed
        self.manualActivity = manualActivity
        self.elevationCorrected = elevationCorrected
        self.autoCalcCalories = autoCalcCalories
        self.favorite = favorite
    }

    enum CodingKeys: String, CodingKey {
        case isOriginal
        case fileFormat
        case lastUpdateDate
        case uploadedDate
        case videoUrl
        case userInfoDto
        case childIds
        case childActivityTypes
        case sensors
        case activityImages
        case manufacturer
        case lapCount
        case eBikeMaxAssistModes
        case eBikeBatteryUsage
        case eBikeBatteryRemaining
        case eBikeAssistModeInfoDTOList
        case hasRunPowerWindData
        case calendarEventInfo
        case isWheelchair
        case specializedWorkoutCategories
        case hasMultiDayActivities
        case personalRecord
        case gcj02
        case runPowerWindDataEnabled
        case trimmed
        case manualActivity
        case elevationCorrected
        case autoCalcCalories
        case favorite
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.isOriginal = container.lenient(Bool.self, forKey: .isOriginal)
        self.fileFormat = container.lenient(ApplicationFormatDTO.self, forKey: .fileFormat)
        self.lastUpdateDate = container.lenient(String.self, forKey: .lastUpdateDate)
        self.uploadedDate = container.lenient(String.self, forKey: .uploadedDate)
        self.videoUrl = container.lenient(String.self, forKey: .videoUrl)
        self.userInfoDto = container.lenient(UserInfoDto.self, forKey: .userInfoDto)
        self.childIds = container.lenientArray(Int.self, forKey: .childIds)
        self.childActivityTypes = container.lenientArray(String.self, forKey: .childActivityTypes)
        self.sensors = container.lenientArray(SensorInfoDTO.self, forKey: .sensors)
        self.activityImages = container.lenientArray(ActivityImageDTO.self, forKey: .activityImages)
        self.manufacturer = container.lenient(String.self, forKey: .manufacturer)
        self.lapCount = container.lenient(Int.self, forKey: .lapCount)
        self.eBikeMaxAssistModes = container.lenient(Int.self, forKey: .eBikeMaxAssistModes)
        self.eBikeBatteryUsage = container.lenient(Int.self, forKey: .eBikeBatteryUsage)
        self.eBikeBatteryRemaining = container.lenient(Int.self, forKey: .eBikeBatteryRemaining)
        self.eBikeAssistModeInfoDTOList = container.lenientArray(EBikeAssistModeInfoDTO.self, forKey: .eBikeAssistModeInfoDTOList)
        self.hasRunPowerWindData = container.lenient(Bool.self, forKey: .hasRunPowerWindData)
        self.calendarEventInfo = container.lenient(CalendarEventInfoDTO.self, forKey: .calendarEventInfo)
        self.isWheelchair = container.lenient(Bool.self, forKey: .isWheelchair)
        self.specializedWorkoutCategories = container.lenientArray(String.self, forKey: .specializedWorkoutCategories)
        self.hasMultiDayActivities = container.lenient(Bool.self, forKey: .hasMultiDayActivities)
        self.personalRecord = container.lenient(Bool.self, forKey: .personalRecord)
        self.gcj02 = container.lenient(Bool.self, forKey: .gcj02)
        self.runPowerWindDataEnabled = container.lenient(Bool.self, forKey: .runPowerWindDataEnabled)
        self.trimmed = container.lenient(Bool.self, forKey: .trimmed)
        self.manualActivity = container.lenient(Bool.self, forKey: .manualActivity)
        self.elevationCorrected = container.lenient(Bool.self, forKey: .elevationCorrected)
        self.autoCalcCalories = container.lenient(Bool.self, forKey: .autoCalcCalories)
        self.favorite = container.lenient(Bool.self, forKey: .favorite)
    }
}
