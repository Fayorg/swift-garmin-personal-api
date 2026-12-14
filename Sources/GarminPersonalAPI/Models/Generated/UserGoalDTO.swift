import Foundation

public struct UserGoalDTO: Codable, Sendable, Hashable {
    public var userGoalCategory: String?
    public var userGoalType: String?
    public var startDate: ConnectDate?
    public var endDate: ConnectDate?
    public var goalName: String?
    public var goalValue: Double?
    public var updateDate: ConnectDate?
    public var createDate: ConnectTimestamp?
    public var trackingPeriodType: String?

    public init(
        userGoalCategory: String? = nil,
        userGoalType: String? = nil,
        startDate: ConnectDate? = nil,
        endDate: ConnectDate? = nil,
        goalName: String? = nil,
        goalValue: Double? = nil,
        updateDate: ConnectDate? = nil,
        createDate: ConnectTimestamp? = nil,
        trackingPeriodType: String? = nil
    ) {
        self.userGoalCategory = userGoalCategory
        self.userGoalType = userGoalType
        self.startDate = startDate
        self.endDate = endDate
        self.goalName = goalName
        self.goalValue = goalValue
        self.updateDate = updateDate
        self.createDate = createDate
        self.trackingPeriodType = trackingPeriodType
    }

    enum CodingKeys: String, CodingKey {
        case userGoalCategory
        case userGoalType
        case startDate
        case endDate
        case goalName
        case goalValue
        case updateDate
        case createDate
        case trackingPeriodType
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userGoalCategory = container.lenient(String.self, forKey: .userGoalCategory)
        self.userGoalType = container.lenient(String.self, forKey: .userGoalType)
        self.startDate = container.lenient(ConnectDate.self, forKey: .startDate)
        self.endDate = container.lenient(ConnectDate.self, forKey: .endDate)
        self.goalName = container.lenient(String.self, forKey: .goalName)
        self.goalValue = container.lenient(Double.self, forKey: .goalValue)
        self.updateDate = container.lenient(ConnectDate.self, forKey: .updateDate)
        self.createDate = container.lenient(ConnectTimestamp.self, forKey: .createDate)
        self.trackingPeriodType = container.lenient(String.self, forKey: .trackingPeriodType)
    }
}
