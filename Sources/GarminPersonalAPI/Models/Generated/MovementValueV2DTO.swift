import Foundation

public struct MovementValueV2DTO: Codable, Sendable, Hashable {
    public var goal: Int?
    public var value: Int?
    public var distanceInMeters: Double?

    public init(
        goal: Int? = nil,
        value: Int? = nil,
        distanceInMeters: Double? = nil
    ) {
        self.goal = goal
        self.value = value
        self.distanceInMeters = distanceInMeters
    }

    enum CodingKeys: String, CodingKey {
        case goal
        case value
        case distanceInMeters
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.goal = container.lenient(Int.self, forKey: .goal)
        self.value = container.lenient(Int.self, forKey: .value)
        self.distanceInMeters = container.lenient(Double.self, forKey: .distanceInMeters)
    }
}
