import Foundation

public struct CalendarEventInfoDTO: Codable, Sendable, Hashable {
    public var completionTargetValue: Double?
    public var completionTargetUnitType: String?
    public var customGoalValue: Double?
    public var customGoalUnitType: String?

    public init(
        completionTargetValue: Double? = nil,
        completionTargetUnitType: String? = nil,
        customGoalValue: Double? = nil,
        customGoalUnitType: String? = nil
    ) {
        self.completionTargetValue = completionTargetValue
        self.completionTargetUnitType = completionTargetUnitType
        self.customGoalValue = customGoalValue
        self.customGoalUnitType = customGoalUnitType
    }

    enum CodingKeys: String, CodingKey {
        case completionTargetValue
        case completionTargetUnitType
        case customGoalValue
        case customGoalUnitType
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.completionTargetValue = container.lenient(Double.self, forKey: .completionTargetValue)
        self.completionTargetUnitType = container.lenient(String.self, forKey: .completionTargetUnitType)
        self.customGoalValue = container.lenient(Double.self, forKey: .customGoalValue)
        self.customGoalUnitType = container.lenient(String.self, forKey: .customGoalUnitType)
    }
}
