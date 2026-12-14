import Foundation

public struct FitnessAgeComponent: Codable, Sendable, Hashable {
    public var value: Double?
    public var targetValue: Double?
    public var improvementValue: Double?
    public var potentialAge: Double?
    public var priority: Double?
    public var stale: Bool?
    public var staleInputs: [String]?
    public var lastMeasurementDate: String?
    public var numOfWeeksForIm: Int?

    public init(
        value: Double? = nil,
        targetValue: Double? = nil,
        improvementValue: Double? = nil,
        potentialAge: Double? = nil,
        priority: Double? = nil,
        stale: Bool? = nil,
        staleInputs: [String]? = nil,
        lastMeasurementDate: String? = nil,
        numOfWeeksForIm: Int? = nil
    ) {
        self.value = value
        self.targetValue = targetValue
        self.improvementValue = improvementValue
        self.potentialAge = potentialAge
        self.priority = priority
        self.stale = stale
        self.staleInputs = staleInputs
        self.lastMeasurementDate = lastMeasurementDate
        self.numOfWeeksForIm = numOfWeeksForIm
    }

    enum CodingKeys: String, CodingKey {
        case value
        case targetValue
        case improvementValue
        case potentialAge
        case priority
        case stale
        case staleInputs
        case lastMeasurementDate
        case numOfWeeksForIm
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.value = container.lenient(Double.self, forKey: .value)
        self.targetValue = container.lenient(Double.self, forKey: .targetValue)
        self.improvementValue = container.lenient(Double.self, forKey: .improvementValue)
        self.potentialAge = container.lenient(Double.self, forKey: .potentialAge)
        self.priority = container.lenient(Double.self, forKey: .priority)
        self.stale = container.lenient(Bool.self, forKey: .stale)
        self.staleInputs = container.lenientArray(String.self, forKey: .staleInputs)
        self.lastMeasurementDate = container.lenient(String.self, forKey: .lastMeasurementDate)
        self.numOfWeeksForIm = container.lenient(Int.self, forKey: .numOfWeeksForIm)
    }
}
