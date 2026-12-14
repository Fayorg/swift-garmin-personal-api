import Foundation

public struct IntensityMinutesV2DTO: Codable, Sendable, Hashable {
    public var goal: Int?
    public var moderate: Int?
    public var vigorous: Int?

    public init(
        goal: Int? = nil,
        moderate: Int? = nil,
        vigorous: Int? = nil
    ) {
        self.goal = goal
        self.moderate = moderate
        self.vigorous = vigorous
    }

    enum CodingKeys: String, CodingKey {
        case goal
        case moderate
        case vigorous
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.goal = container.lenient(Int.self, forKey: .goal)
        self.moderate = container.lenient(Int.self, forKey: .moderate)
        self.vigorous = container.lenient(Int.self, forKey: .vigorous)
    }
}
