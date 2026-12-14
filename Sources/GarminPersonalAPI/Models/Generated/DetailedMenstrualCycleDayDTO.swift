import Foundation

public struct DetailedMenstrualCycleDayDTO: Codable, Sendable, Hashable {
    public var dayLog: DailyMenstrualCycleLogDTO?
    public var daySummary: MenstrualCycleSummaryDTO?
    public var weightGoals: WeightGoalRangeDTO?

    public init(
        dayLog: DailyMenstrualCycleLogDTO? = nil,
        daySummary: MenstrualCycleSummaryDTO? = nil,
        weightGoals: WeightGoalRangeDTO? = nil
    ) {
        self.dayLog = dayLog
        self.daySummary = daySummary
        self.weightGoals = weightGoals
    }

    enum CodingKeys: String, CodingKey {
        case dayLog
        case daySummary
        case weightGoals
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.dayLog = container.lenient(DailyMenstrualCycleLogDTO.self, forKey: .dayLog)
        self.daySummary = container.lenient(MenstrualCycleSummaryDTO.self, forKey: .daySummary)
        self.weightGoals = container.lenient(WeightGoalRangeDTO.self, forKey: .weightGoals)
    }
}
