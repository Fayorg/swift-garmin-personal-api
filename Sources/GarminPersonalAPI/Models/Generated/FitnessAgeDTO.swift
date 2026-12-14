import Foundation

public struct FitnessAgeDTO: Codable, Sendable, Hashable {
    public var chronologicalAge: Int?
    public var fitnessAge: Double?
    public var achievableFitnessAge: Double?
    public var previousFitnessAge: Double?
    public var components: [String: FitnessAgeComponent]?
    public var lastUpdated: String?
    public var invalidReason: String?

    public init(
        chronologicalAge: Int? = nil,
        fitnessAge: Double? = nil,
        achievableFitnessAge: Double? = nil,
        previousFitnessAge: Double? = nil,
        components: [String: FitnessAgeComponent]? = nil,
        lastUpdated: String? = nil,
        invalidReason: String? = nil
    ) {
        self.chronologicalAge = chronologicalAge
        self.fitnessAge = fitnessAge
        self.achievableFitnessAge = achievableFitnessAge
        self.previousFitnessAge = previousFitnessAge
        self.components = components
        self.lastUpdated = lastUpdated
        self.invalidReason = invalidReason
    }

    enum CodingKeys: String, CodingKey {
        case chronologicalAge
        case fitnessAge
        case achievableFitnessAge
        case previousFitnessAge
        case components
        case lastUpdated
        case invalidReason
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.chronologicalAge = container.lenient(Int.self, forKey: .chronologicalAge)
        self.fitnessAge = container.lenient(Double.self, forKey: .fitnessAge)
        self.achievableFitnessAge = container.lenient(Double.self, forKey: .achievableFitnessAge)
        self.previousFitnessAge = container.lenient(Double.self, forKey: .previousFitnessAge)
        self.components = container.lenientDictionary(FitnessAgeComponent.self, forKey: .components)
        self.lastUpdated = container.lenient(String.self, forKey: .lastUpdated)
        self.invalidReason = container.lenient(String.self, forKey: .invalidReason)
    }
}
