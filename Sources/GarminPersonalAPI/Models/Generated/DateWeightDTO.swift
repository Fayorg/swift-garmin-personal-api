import Foundation

public struct DateWeightDTO: Codable, Sendable, Hashable {
    public var date: Double?
    public var calendarDate: String?
    public var weight: Double?
    public var bmi: Double?
    public var bodyFat: Double?
    public var bodyWater: Double?
    public var boneMass: Int?
    public var muscleMass: Int?
    public var physiqueRating: Int?
    public var visceralFat: Int?
    public var metabolicAge: Double?
    public var timestampGMT: Double?
    public var weightDelta: Double?
    public var samplePk: Int?
    public var sourceType: String?

    public init(
        date: Double? = nil,
        calendarDate: String? = nil,
        weight: Double? = nil,
        bmi: Double? = nil,
        bodyFat: Double? = nil,
        bodyWater: Double? = nil,
        boneMass: Int? = nil,
        muscleMass: Int? = nil,
        physiqueRating: Int? = nil,
        visceralFat: Int? = nil,
        metabolicAge: Double? = nil,
        timestampGMT: Double? = nil,
        weightDelta: Double? = nil,
        samplePk: Int? = nil,
        sourceType: String? = nil
    ) {
        self.date = date
        self.calendarDate = calendarDate
        self.weight = weight
        self.bmi = bmi
        self.bodyFat = bodyFat
        self.bodyWater = bodyWater
        self.boneMass = boneMass
        self.muscleMass = muscleMass
        self.physiqueRating = physiqueRating
        self.visceralFat = visceralFat
        self.metabolicAge = metabolicAge
        self.timestampGMT = timestampGMT
        self.weightDelta = weightDelta
        self.samplePk = samplePk
        self.sourceType = sourceType
    }

    enum CodingKeys: String, CodingKey {
        case date
        case calendarDate
        case weight
        case bmi
        case bodyFat
        case bodyWater
        case boneMass
        case muscleMass
        case physiqueRating
        case visceralFat
        case metabolicAge
        case timestampGMT
        case weightDelta
        case samplePk
        case sourceType
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.date = container.lenient(Double.self, forKey: .date)
        self.calendarDate = container.lenient(String.self, forKey: .calendarDate)
        self.weight = container.lenient(Double.self, forKey: .weight)
        self.bmi = container.lenient(Double.self, forKey: .bmi)
        self.bodyFat = container.lenient(Double.self, forKey: .bodyFat)
        self.bodyWater = container.lenient(Double.self, forKey: .bodyWater)
        self.boneMass = container.lenient(Int.self, forKey: .boneMass)
        self.muscleMass = container.lenient(Int.self, forKey: .muscleMass)
        self.physiqueRating = container.lenient(Int.self, forKey: .physiqueRating)
        self.visceralFat = container.lenient(Int.self, forKey: .visceralFat)
        self.metabolicAge = container.lenient(Double.self, forKey: .metabolicAge)
        self.timestampGMT = container.lenient(Double.self, forKey: .timestampGMT)
        self.weightDelta = container.lenient(Double.self, forKey: .weightDelta)
        self.samplePk = container.lenient(Int.self, forKey: .samplePk)
        self.sourceType = container.lenient(String.self, forKey: .sourceType)
    }
}
