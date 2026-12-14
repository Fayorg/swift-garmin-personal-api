import Foundation

public struct UserGoalsRangeDTO: Codable, Sendable, Hashable {
    public var userGoals: [UserGoalDTO]?
    public var userGoalRanges: [UserGoalHighLowRangeDTO]?

    public init(
        userGoals: [UserGoalDTO]? = nil,
        userGoalRanges: [UserGoalHighLowRangeDTO]? = nil
    ) {
        self.userGoals = userGoals
        self.userGoalRanges = userGoalRanges
    }

    enum CodingKeys: String, CodingKey {
        case userGoals
        case userGoalRanges
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userGoals = container.lenientArray(UserGoalDTO.self, forKey: .userGoals)
        self.userGoalRanges = container.lenientArray(UserGoalHighLowRangeDTO.self, forKey: .userGoalRanges)
    }
}
