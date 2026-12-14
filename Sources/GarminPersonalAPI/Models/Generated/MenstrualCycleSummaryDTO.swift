import Foundation

public struct MenstrualCycleSummaryDTO: Codable, Sendable, Hashable {
    public var analysis: MenstrualCycleAnalysisDTO?
    public var currentPhase: Int?
    public var cycleType: String?
    public var dayInCycle: Int?
    public var daysUntilNextPhase: Int?
    public var deliveryDate: ConnectDate?
    public var dueDate: ConnectDate?
    public var educationContentMod: Int?
    public var endDate: ConnectDate?
    public var feedbackPhrase: String?
    public var fertileWindowStart: Int?
    public var isSkinTempMct: Bool?
    public var lengthOfCurrentPhase: Int?
    public var lengthOfFertileWindow: Int?
    public var lutealPhaseStart: Int?
    public var numberOfWeek: Int?
    public var overlapCycleList: [OverlapCycle]?
    public var periodLength: Int?
    public var predictedCycle: Bool?
    public var predictedCycleLength: Int?
    public var predictedOvulationDate: ConnectDate?
    public var pregnancyCycle: Bool?
    public var startDate: ConnectDate?

    public init(
        analysis: MenstrualCycleAnalysisDTO? = nil,
        currentPhase: Int? = nil,
        cycleType: String? = nil,
        dayInCycle: Int? = nil,
        daysUntilNextPhase: Int? = nil,
        deliveryDate: ConnectDate? = nil,
        dueDate: ConnectDate? = nil,
        educationContentMod: Int? = nil,
        endDate: ConnectDate? = nil,
        feedbackPhrase: String? = nil,
        fertileWindowStart: Int? = nil,
        isSkinTempMct: Bool? = nil,
        lengthOfCurrentPhase: Int? = nil,
        lengthOfFertileWindow: Int? = nil,
        lutealPhaseStart: Int? = nil,
        numberOfWeek: Int? = nil,
        overlapCycleList: [OverlapCycle]? = nil,
        periodLength: Int? = nil,
        predictedCycle: Bool? = nil,
        predictedCycleLength: Int? = nil,
        predictedOvulationDate: ConnectDate? = nil,
        pregnancyCycle: Bool? = nil,
        startDate: ConnectDate? = nil
    ) {
        self.analysis = analysis
        self.currentPhase = currentPhase
        self.cycleType = cycleType
        self.dayInCycle = dayInCycle
        self.daysUntilNextPhase = daysUntilNextPhase
        self.deliveryDate = deliveryDate
        self.dueDate = dueDate
        self.educationContentMod = educationContentMod
        self.endDate = endDate
        self.feedbackPhrase = feedbackPhrase
        self.fertileWindowStart = fertileWindowStart
        self.isSkinTempMct = isSkinTempMct
        self.lengthOfCurrentPhase = lengthOfCurrentPhase
        self.lengthOfFertileWindow = lengthOfFertileWindow
        self.lutealPhaseStart = lutealPhaseStart
        self.numberOfWeek = numberOfWeek
        self.overlapCycleList = overlapCycleList
        self.periodLength = periodLength
        self.predictedCycle = predictedCycle
        self.predictedCycleLength = predictedCycleLength
        self.predictedOvulationDate = predictedOvulationDate
        self.pregnancyCycle = pregnancyCycle
        self.startDate = startDate
    }

    enum CodingKeys: String, CodingKey {
        case analysis
        case currentPhase
        case cycleType
        case dayInCycle
        case daysUntilNextPhase
        case deliveryDate
        case dueDate
        case educationContentMod
        case endDate
        case feedbackPhrase
        case fertileWindowStart
        case isSkinTempMct
        case lengthOfCurrentPhase
        case lengthOfFertileWindow
        case lutealPhaseStart
        case numberOfWeek
        case overlapCycleList
        case periodLength
        case predictedCycle
        case predictedCycleLength
        case predictedOvulationDate
        case pregnancyCycle
        case startDate
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.analysis = container.lenient(MenstrualCycleAnalysisDTO.self, forKey: .analysis)
        self.currentPhase = container.lenient(Int.self, forKey: .currentPhase)
        self.cycleType = container.lenient(String.self, forKey: .cycleType)
        self.dayInCycle = container.lenient(Int.self, forKey: .dayInCycle)
        self.daysUntilNextPhase = container.lenient(Int.self, forKey: .daysUntilNextPhase)
        self.deliveryDate = container.lenient(ConnectDate.self, forKey: .deliveryDate)
        self.dueDate = container.lenient(ConnectDate.self, forKey: .dueDate)
        self.educationContentMod = container.lenient(Int.self, forKey: .educationContentMod)
        self.endDate = container.lenient(ConnectDate.self, forKey: .endDate)
        self.feedbackPhrase = container.lenient(String.self, forKey: .feedbackPhrase)
        self.fertileWindowStart = container.lenient(Int.self, forKey: .fertileWindowStart)
        self.isSkinTempMct = container.lenient(Bool.self, forKey: .isSkinTempMct)
        self.lengthOfCurrentPhase = container.lenient(Int.self, forKey: .lengthOfCurrentPhase)
        self.lengthOfFertileWindow = container.lenient(Int.self, forKey: .lengthOfFertileWindow)
        self.lutealPhaseStart = container.lenient(Int.self, forKey: .lutealPhaseStart)
        self.numberOfWeek = container.lenient(Int.self, forKey: .numberOfWeek)
        self.overlapCycleList = container.lenientArray(OverlapCycle.self, forKey: .overlapCycleList)
        self.periodLength = container.lenient(Int.self, forKey: .periodLength)
        self.predictedCycle = container.lenient(Bool.self, forKey: .predictedCycle)
        self.predictedCycleLength = container.lenient(Int.self, forKey: .predictedCycleLength)
        self.predictedOvulationDate = container.lenient(ConnectDate.self, forKey: .predictedOvulationDate)
        self.pregnancyCycle = container.lenient(Bool.self, forKey: .pregnancyCycle)
        self.startDate = container.lenient(ConnectDate.self, forKey: .startDate)
    }
}
