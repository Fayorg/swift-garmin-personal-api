import Foundation

public struct CycleTypeAnalysisDTO: Codable, Sendable, Hashable {
    public var cycleLengthDeviationDays: Int?
    public var cycleStartDate: ConnectDate?
    public var cycleType: String?
    public var cycleVariability: Int?
    public var cycleVariabilityClassifier: String?
    public var follicularLengthDeviationDays: Int?
    public var hasAmenorrhea: Bool?
    public var isAtypical: Bool?
    public var lutealLengthDeviationDays: Int?
    public var medianCycleLength: Int?
    public var medianCycleLengthClassifier: String?
    public var periodLengthDeviationDays: Int?
    public var prolongedPeriods: Int?
    public var prolongedPeriodsClassifier: String?

    public init(
        cycleLengthDeviationDays: Int? = nil,
        cycleStartDate: ConnectDate? = nil,
        cycleType: String? = nil,
        cycleVariability: Int? = nil,
        cycleVariabilityClassifier: String? = nil,
        follicularLengthDeviationDays: Int? = nil,
        hasAmenorrhea: Bool? = nil,
        isAtypical: Bool? = nil,
        lutealLengthDeviationDays: Int? = nil,
        medianCycleLength: Int? = nil,
        medianCycleLengthClassifier: String? = nil,
        periodLengthDeviationDays: Int? = nil,
        prolongedPeriods: Int? = nil,
        prolongedPeriodsClassifier: String? = nil
    ) {
        self.cycleLengthDeviationDays = cycleLengthDeviationDays
        self.cycleStartDate = cycleStartDate
        self.cycleType = cycleType
        self.cycleVariability = cycleVariability
        self.cycleVariabilityClassifier = cycleVariabilityClassifier
        self.follicularLengthDeviationDays = follicularLengthDeviationDays
        self.hasAmenorrhea = hasAmenorrhea
        self.isAtypical = isAtypical
        self.lutealLengthDeviationDays = lutealLengthDeviationDays
        self.medianCycleLength = medianCycleLength
        self.medianCycleLengthClassifier = medianCycleLengthClassifier
        self.periodLengthDeviationDays = periodLengthDeviationDays
        self.prolongedPeriods = prolongedPeriods
        self.prolongedPeriodsClassifier = prolongedPeriodsClassifier
    }

    enum CodingKeys: String, CodingKey {
        case cycleLengthDeviationDays
        case cycleStartDate
        case cycleType
        case cycleVariability
        case cycleVariabilityClassifier
        case follicularLengthDeviationDays
        case hasAmenorrhea
        case isAtypical
        case lutealLengthDeviationDays
        case medianCycleLength
        case medianCycleLengthClassifier
        case periodLengthDeviationDays
        case prolongedPeriods
        case prolongedPeriodsClassifier
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.cycleLengthDeviationDays = container.lenient(Int.self, forKey: .cycleLengthDeviationDays)
        self.cycleStartDate = container.lenient(ConnectDate.self, forKey: .cycleStartDate)
        self.cycleType = container.lenient(String.self, forKey: .cycleType)
        self.cycleVariability = container.lenient(Int.self, forKey: .cycleVariability)
        self.cycleVariabilityClassifier = container.lenient(String.self, forKey: .cycleVariabilityClassifier)
        self.follicularLengthDeviationDays = container.lenient(Int.self, forKey: .follicularLengthDeviationDays)
        self.hasAmenorrhea = container.lenient(Bool.self, forKey: .hasAmenorrhea)
        self.isAtypical = container.lenient(Bool.self, forKey: .isAtypical)
        self.lutealLengthDeviationDays = container.lenient(Int.self, forKey: .lutealLengthDeviationDays)
        self.medianCycleLength = container.lenient(Int.self, forKey: .medianCycleLength)
        self.medianCycleLengthClassifier = container.lenient(String.self, forKey: .medianCycleLengthClassifier)
        self.periodLengthDeviationDays = container.lenient(Int.self, forKey: .periodLengthDeviationDays)
        self.prolongedPeriods = container.lenient(Int.self, forKey: .prolongedPeriods)
        self.prolongedPeriodsClassifier = container.lenient(String.self, forKey: .prolongedPeriodsClassifier)
    }
}
