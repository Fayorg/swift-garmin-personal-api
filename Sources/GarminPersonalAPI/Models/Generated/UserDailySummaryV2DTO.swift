import Foundation

public struct UserDailySummaryV2DTO: Codable, Sendable, Hashable {
    public var uuid: String?
    public var userProfilePk: Int?
    public var calendarDate: String?
    public var source: String?
    public var includesWellnessData: Bool?
    public var includesActivityData: Bool?
    public var wellnessChronology: WellnessChronologyV2DTO?
    public var movement: MovementV2DTO?
    public var calories: CaloriesV2DTO?
    public var heartRate: HeartRateV2DTO?
    public var intensityMinutes: IntensityMinutesV2DTO?
    public var stress: StressV2DTO?
    public var bodyBattery: BodyBatteryV2DTO?
    public var hydration: HydrationV2DTO?
    public var respiration: RespirationV2DTO?
    public var pulseOx: PulseOxV2DTO?
    public var jetLag: JetLagV2DTO?

    public init(
        uuid: String? = nil,
        userProfilePk: Int? = nil,
        calendarDate: String? = nil,
        source: String? = nil,
        includesWellnessData: Bool? = nil,
        includesActivityData: Bool? = nil,
        wellnessChronology: WellnessChronologyV2DTO? = nil,
        movement: MovementV2DTO? = nil,
        calories: CaloriesV2DTO? = nil,
        heartRate: HeartRateV2DTO? = nil,
        intensityMinutes: IntensityMinutesV2DTO? = nil,
        stress: StressV2DTO? = nil,
        bodyBattery: BodyBatteryV2DTO? = nil,
        hydration: HydrationV2DTO? = nil,
        respiration: RespirationV2DTO? = nil,
        pulseOx: PulseOxV2DTO? = nil,
        jetLag: JetLagV2DTO? = nil
    ) {
        self.uuid = uuid
        self.userProfilePk = userProfilePk
        self.calendarDate = calendarDate
        self.source = source
        self.includesWellnessData = includesWellnessData
        self.includesActivityData = includesActivityData
        self.wellnessChronology = wellnessChronology
        self.movement = movement
        self.calories = calories
        self.heartRate = heartRate
        self.intensityMinutes = intensityMinutes
        self.stress = stress
        self.bodyBattery = bodyBattery
        self.hydration = hydration
        self.respiration = respiration
        self.pulseOx = pulseOx
        self.jetLag = jetLag
    }

    enum CodingKeys: String, CodingKey {
        case uuid
        case userProfilePk
        case calendarDate
        case source
        case includesWellnessData
        case includesActivityData
        case wellnessChronology
        case movement
        case calories
        case heartRate
        case intensityMinutes
        case stress
        case bodyBattery
        case hydration
        case respiration
        case pulseOx
        case jetLag
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.uuid = container.lenient(String.self, forKey: .uuid)
        self.userProfilePk = container.lenient(Int.self, forKey: .userProfilePk)
        self.calendarDate = container.lenient(String.self, forKey: .calendarDate)
        self.source = container.lenient(String.self, forKey: .source)
        self.includesWellnessData = container.lenient(Bool.self, forKey: .includesWellnessData)
        self.includesActivityData = container.lenient(Bool.self, forKey: .includesActivityData)
        self.wellnessChronology = container.lenient(WellnessChronologyV2DTO.self, forKey: .wellnessChronology)
        self.movement = container.lenient(MovementV2DTO.self, forKey: .movement)
        self.calories = container.lenient(CaloriesV2DTO.self, forKey: .calories)
        self.heartRate = container.lenient(HeartRateV2DTO.self, forKey: .heartRate)
        self.intensityMinutes = container.lenient(IntensityMinutesV2DTO.self, forKey: .intensityMinutes)
        self.stress = container.lenient(StressV2DTO.self, forKey: .stress)
        self.bodyBattery = container.lenient(BodyBatteryV2DTO.self, forKey: .bodyBattery)
        self.hydration = container.lenient(HydrationV2DTO.self, forKey: .hydration)
        self.respiration = container.lenient(RespirationV2DTO.self, forKey: .respiration)
        self.pulseOx = container.lenient(PulseOxV2DTO.self, forKey: .pulseOx)
        self.jetLag = container.lenient(JetLagV2DTO.self, forKey: .jetLag)
    }
}
