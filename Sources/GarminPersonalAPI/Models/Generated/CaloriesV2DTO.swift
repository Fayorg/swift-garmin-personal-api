import Foundation

public struct CaloriesV2DTO: Codable, Sendable, Hashable {
    public var burnedResting: Int?
    public var burnedActive: Int?
    public var burnedTotal: Int?
    public var consumedGoal: Int?
    public var consumedValue: Int?
    public var consumedRemaining: Int?

    public init(
        burnedResting: Int? = nil,
        burnedActive: Int? = nil,
        burnedTotal: Int? = nil,
        consumedGoal: Int? = nil,
        consumedValue: Int? = nil,
        consumedRemaining: Int? = nil
    ) {
        self.burnedResting = burnedResting
        self.burnedActive = burnedActive
        self.burnedTotal = burnedTotal
        self.consumedGoal = consumedGoal
        self.consumedValue = consumedValue
        self.consumedRemaining = consumedRemaining
    }

    enum CodingKeys: String, CodingKey {
        case burnedResting
        case burnedActive
        case burnedTotal
        case consumedGoal
        case consumedValue
        case consumedRemaining
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.burnedResting = container.lenient(Int.self, forKey: .burnedResting)
        self.burnedActive = container.lenient(Int.self, forKey: .burnedActive)
        self.burnedTotal = container.lenient(Int.self, forKey: .burnedTotal)
        self.consumedGoal = container.lenient(Int.self, forKey: .consumedGoal)
        self.consumedValue = container.lenient(Int.self, forKey: .consumedValue)
        self.consumedRemaining = container.lenient(Int.self, forKey: .consumedRemaining)
    }
}
