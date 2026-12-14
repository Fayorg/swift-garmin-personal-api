import Foundation

public struct HydrationV2DTO: Codable, Sendable, Hashable {
    public var goalInMl: Int?
    public var goalInFractionalMl: Double?
    public var consumedInFractionalMl: Double?
    public var consumedInMl: Int?

    public init(
        goalInMl: Int? = nil,
        goalInFractionalMl: Double? = nil,
        consumedInFractionalMl: Double? = nil,
        consumedInMl: Int? = nil
    ) {
        self.goalInMl = goalInMl
        self.goalInFractionalMl = goalInFractionalMl
        self.consumedInFractionalMl = consumedInFractionalMl
        self.consumedInMl = consumedInMl
    }

    enum CodingKeys: String, CodingKey {
        case goalInMl
        case goalInFractionalMl
        case consumedInFractionalMl
        case consumedInMl
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.goalInMl = container.lenient(Int.self, forKey: .goalInMl)
        self.goalInFractionalMl = container.lenient(Double.self, forKey: .goalInFractionalMl)
        self.consumedInFractionalMl = container.lenient(Double.self, forKey: .consumedInFractionalMl)
        self.consumedInMl = container.lenient(Int.self, forKey: .consumedInMl)
    }
}
