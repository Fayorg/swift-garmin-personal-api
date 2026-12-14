import Foundation

public struct UserGoalHighLowRangeDTO: Codable, Sendable, Hashable {
    public var userGoalCategory: String?
    public var userGoalType: String?
    public var startDate: ConnectDate?
    public var endDate: ConnectDate?
    public var lowWeightGoalInGrams: Double?
    public var highWeightGoalInGrams: Double?
    public var weekNum: Int?
    public var trackingPeriodType: String?

    public init(
        userGoalCategory: String? = nil,
        userGoalType: String? = nil,
        startDate: ConnectDate? = nil,
        endDate: ConnectDate? = nil,
        lowWeightGoalInGrams: Double? = nil,
        highWeightGoalInGrams: Double? = nil,
        weekNum: Int? = nil,
        trackingPeriodType: String? = nil
    ) {
        self.userGoalCategory = userGoalCategory
        self.userGoalType = userGoalType
        self.startDate = startDate
        self.endDate = endDate
        self.lowWeightGoalInGrams = lowWeightGoalInGrams
        self.highWeightGoalInGrams = highWeightGoalInGrams
        self.weekNum = weekNum
        self.trackingPeriodType = trackingPeriodType
    }

    enum CodingKeys: String, CodingKey {
        case userGoalCategory
        case userGoalType
        case startDate
        case endDate
        case lowWeightGoalInGrams
        case highWeightGoalInGrams
        case weekNum
        case trackingPeriodType
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userGoalCategory = container.lenient(String.self, forKey: .userGoalCategory)
        self.userGoalType = container.lenient(String.self, forKey: .userGoalType)
        self.startDate = container.lenient(ConnectDate.self, forKey: .startDate)
        self.endDate = container.lenient(ConnectDate.self, forKey: .endDate)
        self.lowWeightGoalInGrams = container.lenient(Double.self, forKey: .lowWeightGoalInGrams)
        self.highWeightGoalInGrams = container.lenient(Double.self, forKey: .highWeightGoalInGrams)
        self.weekNum = container.lenient(Int.self, forKey: .weekNum)
        self.trackingPeriodType = container.lenient(String.self, forKey: .trackingPeriodType)
    }
}
