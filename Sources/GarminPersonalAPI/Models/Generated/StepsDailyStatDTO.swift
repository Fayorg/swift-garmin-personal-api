import Foundation

public struct StepsDailyStatDTO: Codable, Sendable, Hashable {
    public var calendarDate: String?
    public var totalSteps: Int?
    public var totalDistance: Int?
    public var stepGoal: Int?

    public init(
        calendarDate: String? = nil,
        totalSteps: Int? = nil,
        totalDistance: Int? = nil,
        stepGoal: Int? = nil
    ) {
        self.calendarDate = calendarDate
        self.totalSteps = totalSteps
        self.totalDistance = totalDistance
        self.stepGoal = stepGoal
    }

    enum CodingKeys: String, CodingKey {
        case calendarDate
        case totalSteps
        case totalDistance
        case stepGoal
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.calendarDate = container.lenient(String.self, forKey: .calendarDate)
        self.totalSteps = container.lenient(Int.self, forKey: .totalSteps)
        self.totalDistance = container.lenient(Int.self, forKey: .totalDistance)
        self.stepGoal = container.lenient(Int.self, forKey: .stepGoal)
    }
}
