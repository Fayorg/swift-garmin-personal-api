import Foundation

public struct DailyMenstrualCycleLogDTO: Codable, Sendable, Hashable {
    public var babyMovements: [BabyMovementDTO]?
    public var calendarDate: ConnectDate?
    public var discharge: [String]?
    public var flow: String?
    public var hasBabyMovement: Bool?
    public var hasGlucoseLog: Bool?
    public var moods: [String]?
    public var notes: String?
    public var ovulationDay: Bool?
    public var reportTimestamp: ConnectTimestamp?
    public var sexDrive: String?
    public var sexualActivity: String?
    public var symptoms: [String]?
    public var userProfilePk: Int?

    public init(
        babyMovements: [BabyMovementDTO]? = nil,
        calendarDate: ConnectDate? = nil,
        discharge: [String]? = nil,
        flow: String? = nil,
        hasBabyMovement: Bool? = nil,
        hasGlucoseLog: Bool? = nil,
        moods: [String]? = nil,
        notes: String? = nil,
        ovulationDay: Bool? = nil,
        reportTimestamp: ConnectTimestamp? = nil,
        sexDrive: String? = nil,
        sexualActivity: String? = nil,
        symptoms: [String]? = nil,
        userProfilePk: Int? = nil
    ) {
        self.babyMovements = babyMovements
        self.calendarDate = calendarDate
        self.discharge = discharge
        self.flow = flow
        self.hasBabyMovement = hasBabyMovement
        self.hasGlucoseLog = hasGlucoseLog
        self.moods = moods
        self.notes = notes
        self.ovulationDay = ovulationDay
        self.reportTimestamp = reportTimestamp
        self.sexDrive = sexDrive
        self.sexualActivity = sexualActivity
        self.symptoms = symptoms
        self.userProfilePk = userProfilePk
    }

    enum CodingKeys: String, CodingKey {
        case babyMovements
        case calendarDate
        case discharge
        case flow
        case hasBabyMovement
        case hasGlucoseLog
        case moods
        case notes
        case ovulationDay
        case reportTimestamp
        case sexDrive
        case sexualActivity
        case symptoms
        case userProfilePk
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.babyMovements = container.lenientArray(BabyMovementDTO.self, forKey: .babyMovements)
        self.calendarDate = container.lenient(ConnectDate.self, forKey: .calendarDate)
        self.discharge = container.lenientArray(String.self, forKey: .discharge)
        self.flow = container.lenient(String.self, forKey: .flow)
        self.hasBabyMovement = container.lenient(Bool.self, forKey: .hasBabyMovement)
        self.hasGlucoseLog = container.lenient(Bool.self, forKey: .hasGlucoseLog)
        self.moods = container.lenientArray(String.self, forKey: .moods)
        self.notes = container.lenient(String.self, forKey: .notes)
        self.ovulationDay = container.lenient(Bool.self, forKey: .ovulationDay)
        self.reportTimestamp = container.lenient(ConnectTimestamp.self, forKey: .reportTimestamp)
        self.sexDrive = container.lenient(String.self, forKey: .sexDrive)
        self.sexualActivity = container.lenient(String.self, forKey: .sexualActivity)
        self.symptoms = container.lenientArray(String.self, forKey: .symptoms)
        self.userProfilePk = container.lenient(Int.self, forKey: .userProfilePk)
    }
}
