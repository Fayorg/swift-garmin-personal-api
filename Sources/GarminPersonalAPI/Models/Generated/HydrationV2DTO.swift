import Foundation

public struct HydrationV2DTO: Codable, Sendable, Hashable {
    public var goalInMl: Int?
    public var goalInFractionalMl: Double?
    public var consumedInFractionalMl: Double?

    public init(
        goalInMl: Int? = nil,
        goalInFractionalMl: Double? = nil,
        consumedInFractionalMl: Double? = nil
    ) {
        self.goalInMl = goalInMl
        self.goalInFractionalMl = goalInFractionalMl
        self.consumedInFractionalMl = consumedInFractionalMl
    }

    enum CodingKeys: String, CodingKey {
        case goalInMl
        case goalInFractionalMl
        case consumedInFractionalMl
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.goalInMl = container.lenient(Int.self, forKey: .goalInMl)
        self.goalInFractionalMl = container.lenient(Double.self, forKey: .goalInFractionalMl)
        self.consumedInFractionalMl = container.lenient(Double.self, forKey: .consumedInFractionalMl)
    }
}
