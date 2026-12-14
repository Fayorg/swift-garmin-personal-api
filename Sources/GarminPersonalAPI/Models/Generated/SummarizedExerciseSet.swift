import Foundation

public struct SummarizedExerciseSet: Codable, Sendable, Hashable {
    public var category: String?
    public var subCategory: String?
    public var reps: Int?
    public var volume: Int?
    public var duration: Double?
    public var sets: Int?
    public var maxWeight: Int?
    public var peakPower: Double?
    public var concentricMeanVelocity: Double?

    public init(
        category: String? = nil,
        subCategory: String? = nil,
        reps: Int? = nil,
        volume: Int? = nil,
        duration: Double? = nil,
        sets: Int? = nil,
        maxWeight: Int? = nil,
        peakPower: Double? = nil,
        concentricMeanVelocity: Double? = nil
    ) {
        self.category = category
        self.subCategory = subCategory
        self.reps = reps
        self.volume = volume
        self.duration = duration
        self.sets = sets
        self.maxWeight = maxWeight
        self.peakPower = peakPower
        self.concentricMeanVelocity = concentricMeanVelocity
    }

    enum CodingKeys: String, CodingKey {
        case category
        case subCategory
        case reps
        case volume
        case duration
        case sets
        case maxWeight
        case peakPower
        case concentricMeanVelocity
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.category = container.lenient(String.self, forKey: .category)
        self.subCategory = container.lenient(String.self, forKey: .subCategory)
        self.reps = container.lenient(Int.self, forKey: .reps)
        self.volume = container.lenient(Int.self, forKey: .volume)
        self.duration = container.lenient(Double.self, forKey: .duration)
        self.sets = container.lenient(Int.self, forKey: .sets)
        self.maxWeight = container.lenient(Int.self, forKey: .maxWeight)
        self.peakPower = container.lenient(Double.self, forKey: .peakPower)
        self.concentricMeanVelocity = container.lenient(Double.self, forKey: .concentricMeanVelocity)
    }
}
