import Foundation

public struct WeightAverageDTO: Codable, Sendable, Hashable {
    public var from: Double?
    public var until: Double?
    public var weight: Double?
    public var bmi: Double?
    public var bodyFat: Double?
    public var bodyWater: Double?
    public var boneMass: Int?
    public var muscleMass: Int?
    public var physiqueRating: Int?
    public var visceralFat: Int?
    public var metabolicAge: Double?

    public init(
        from: Double? = nil,
        until: Double? = nil,
        weight: Double? = nil,
        bmi: Double? = nil,
        bodyFat: Double? = nil,
        bodyWater: Double? = nil,
        boneMass: Int? = nil,
        muscleMass: Int? = nil,
        physiqueRating: Int? = nil,
        visceralFat: Int? = nil,
        metabolicAge: Double? = nil
    ) {
        self.from = from
        self.until = until
        self.weight = weight
        self.bmi = bmi
        self.bodyFat = bodyFat
        self.bodyWater = bodyWater
        self.boneMass = boneMass
        self.muscleMass = muscleMass
        self.physiqueRating = physiqueRating
        self.visceralFat = visceralFat
        self.metabolicAge = metabolicAge
    }

    enum CodingKeys: String, CodingKey {
        case from
        case until
        case weight
        case bmi
        case bodyFat
        case bodyWater
        case boneMass
        case muscleMass
        case physiqueRating
        case visceralFat
        case metabolicAge
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.from = container.lenient(Double.self, forKey: .from)
        self.until = container.lenient(Double.self, forKey: .until)
        self.weight = container.lenient(Double.self, forKey: .weight)
        self.bmi = container.lenient(Double.self, forKey: .bmi)
        self.bodyFat = container.lenient(Double.self, forKey: .bodyFat)
        self.bodyWater = container.lenient(Double.self, forKey: .bodyWater)
        self.boneMass = container.lenient(Int.self, forKey: .boneMass)
        self.muscleMass = container.lenient(Int.self, forKey: .muscleMass)
        self.physiqueRating = container.lenient(Int.self, forKey: .physiqueRating)
        self.visceralFat = container.lenient(Int.self, forKey: .visceralFat)
        self.metabolicAge = container.lenient(Double.self, forKey: .metabolicAge)
    }
}
