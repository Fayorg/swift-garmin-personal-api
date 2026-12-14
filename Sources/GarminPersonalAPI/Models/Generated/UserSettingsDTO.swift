import Foundation

public struct UserSettingsDTO: Codable, Sendable, Hashable {
    public var displayName: String?
    public var preferredLocale: String?
    public var measurementSystem: String?
    public var firstDayOfWeek: DayOfWeekDTO?
    public var numberFormat: String?
    public var timeFormat: UnitFormatDTO?
    public var dateFormat: UnitFormatDTO?
    public var powerFormat: UnitFormatDTO?
    public var heartRateFormat: UnitFormatDTO?
    public var timeZone: String?
    public var hydrationMeasurementUnit: String?
    public var hydrationContainers: [HydrationContainer]?
    public var glucoseMeasurementUnit: String?
    public var golfDistanceUnit: String?
    public var golfElevationUnit: String?
    public var golfSpeedUnit: String?
    public var wheelchairModeEnabled: Bool?
    public var availableTrainingDays: [String]?
    public var preferredLongTrainingDays: [String]?

    public init(
        displayName: String? = nil,
        preferredLocale: String? = nil,
        measurementSystem: String? = nil,
        firstDayOfWeek: DayOfWeekDTO? = nil,
        numberFormat: String? = nil,
        timeFormat: UnitFormatDTO? = nil,
        dateFormat: UnitFormatDTO? = nil,
        powerFormat: UnitFormatDTO? = nil,
        heartRateFormat: UnitFormatDTO? = nil,
        timeZone: String? = nil,
        hydrationMeasurementUnit: String? = nil,
        hydrationContainers: [HydrationContainer]? = nil,
        glucoseMeasurementUnit: String? = nil,
        golfDistanceUnit: String? = nil,
        golfElevationUnit: String? = nil,
        golfSpeedUnit: String? = nil,
        wheelchairModeEnabled: Bool? = nil,
        availableTrainingDays: [String]? = nil,
        preferredLongTrainingDays: [String]? = nil
    ) {
        self.displayName = displayName
        self.preferredLocale = preferredLocale
        self.measurementSystem = measurementSystem
        self.firstDayOfWeek = firstDayOfWeek
        self.numberFormat = numberFormat
        self.timeFormat = timeFormat
        self.dateFormat = dateFormat
        self.powerFormat = powerFormat
        self.heartRateFormat = heartRateFormat
        self.timeZone = timeZone
        self.hydrationMeasurementUnit = hydrationMeasurementUnit
        self.hydrationContainers = hydrationContainers
        self.glucoseMeasurementUnit = glucoseMeasurementUnit
        self.golfDistanceUnit = golfDistanceUnit
        self.golfElevationUnit = golfElevationUnit
        self.golfSpeedUnit = golfSpeedUnit
        self.wheelchairModeEnabled = wheelchairModeEnabled
        self.availableTrainingDays = availableTrainingDays
        self.preferredLongTrainingDays = preferredLongTrainingDays
    }

    enum CodingKeys: String, CodingKey {
        case displayName
        case preferredLocale
        case measurementSystem
        case firstDayOfWeek
        case numberFormat
        case timeFormat
        case dateFormat
        case powerFormat
        case heartRateFormat
        case timeZone
        case hydrationMeasurementUnit
        case hydrationContainers
        case glucoseMeasurementUnit
        case golfDistanceUnit
        case golfElevationUnit
        case golfSpeedUnit
        case wheelchairModeEnabled
        case availableTrainingDays
        case preferredLongTrainingDays
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.displayName = container.lenient(String.self, forKey: .displayName)
        self.preferredLocale = container.lenient(String.self, forKey: .preferredLocale)
        self.measurementSystem = container.lenient(String.self, forKey: .measurementSystem)
        self.firstDayOfWeek = container.lenient(DayOfWeekDTO.self, forKey: .firstDayOfWeek)
        self.numberFormat = container.lenient(String.self, forKey: .numberFormat)
        self.timeFormat = container.lenient(UnitFormatDTO.self, forKey: .timeFormat)
        self.dateFormat = container.lenient(UnitFormatDTO.self, forKey: .dateFormat)
        self.powerFormat = container.lenient(UnitFormatDTO.self, forKey: .powerFormat)
        self.heartRateFormat = container.lenient(UnitFormatDTO.self, forKey: .heartRateFormat)
        self.timeZone = container.lenient(String.self, forKey: .timeZone)
        self.hydrationMeasurementUnit = container.lenient(String.self, forKey: .hydrationMeasurementUnit)
        self.hydrationContainers = container.lenientArray(HydrationContainer.self, forKey: .hydrationContainers)
        self.glucoseMeasurementUnit = container.lenient(String.self, forKey: .glucoseMeasurementUnit)
        self.golfDistanceUnit = container.lenient(String.self, forKey: .golfDistanceUnit)
        self.golfElevationUnit = container.lenient(String.self, forKey: .golfElevationUnit)
        self.golfSpeedUnit = container.lenient(String.self, forKey: .golfSpeedUnit)
        self.wheelchairModeEnabled = container.lenient(Bool.self, forKey: .wheelchairModeEnabled)
        self.availableTrainingDays = container.lenientArray(String.self, forKey: .availableTrainingDays)
        self.preferredLongTrainingDays = container.lenientArray(String.self, forKey: .preferredLongTrainingDays)
    }
}
