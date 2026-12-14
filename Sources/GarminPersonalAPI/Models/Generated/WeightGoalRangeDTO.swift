import Foundation

public struct WeightGoalRangeDTO: Codable, Sendable, Hashable {
    public var highWeightGoalInGrams: Double?
    public var lowWeightGoalInGrams: Double?
    public var weekNum: Int?

    public init(
        highWeightGoalInGrams: Double? = nil,
        lowWeightGoalInGrams: Double? = nil,
        weekNum: Int? = nil
    ) {
        self.highWeightGoalInGrams = highWeightGoalInGrams
        self.lowWeightGoalInGrams = lowWeightGoalInGrams
        self.weekNum = weekNum
    }

    enum CodingKeys: String, CodingKey {
        case highWeightGoalInGrams
        case lowWeightGoalInGrams
        case weekNum
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.highWeightGoalInGrams = container.lenient(Double.self, forKey: .highWeightGoalInGrams)
        self.lowWeightGoalInGrams = container.lenient(Double.self, forKey: .lowWeightGoalInGrams)
        self.weekNum = container.lenient(Int.self, forKey: .weekNum)
    }
}
