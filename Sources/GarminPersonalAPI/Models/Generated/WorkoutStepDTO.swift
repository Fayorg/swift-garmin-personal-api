import Foundation

public struct WorkoutStepDTO: Codable, Sendable, Hashable {
    public var stepIndex: Int?
    public var name: String?
    public var intensity: String?
    public var durationType: String?
    public var durationValue: Double?
    public var targetType: String?
    public var targetValue: Double?
    public var targetValueLow: Double?
    public var targetValueHigh: Double?
    public var notes: String?
    public var equipmentType: String?
    public var exerciseCategory: String?
    public var exerciseName: String?
    public var exerciseWeightValue: Double?
    public var weightDisplayUnit: String?

    public init(
        stepIndex: Int? = nil,
        name: String? = nil,
        intensity: String? = nil,
        durationType: String? = nil,
        durationValue: Double? = nil,
        targetType: String? = nil,
        targetValue: Double? = nil,
        targetValueLow: Double? = nil,
        targetValueHigh: Double? = nil,
        notes: String? = nil,
        equipmentType: String? = nil,
        exerciseCategory: String? = nil,
        exerciseName: String? = nil,
        exerciseWeightValue: Double? = nil,
        weightDisplayUnit: String? = nil
    ) {
        self.stepIndex = stepIndex
        self.name = name
        self.intensity = intensity
        self.durationType = durationType
        self.durationValue = durationValue
        self.targetType = targetType
        self.targetValue = targetValue
        self.targetValueLow = targetValueLow
        self.targetValueHigh = targetValueHigh
        self.notes = notes
        self.equipmentType = equipmentType
        self.exerciseCategory = exerciseCategory
        self.exerciseName = exerciseName
        self.exerciseWeightValue = exerciseWeightValue
        self.weightDisplayUnit = weightDisplayUnit
    }

    enum CodingKeys: String, CodingKey {
        case stepIndex
        case name
        case intensity
        case durationType
        case durationValue
        case targetType
        case targetValue
        case targetValueLow
        case targetValueHigh
        case notes
        case equipmentType
        case exerciseCategory
        case exerciseName
        case exerciseWeightValue
        case weightDisplayUnit
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.stepIndex = container.lenient(Int.self, forKey: .stepIndex)
        self.name = container.lenient(String.self, forKey: .name)
        self.intensity = container.lenient(String.self, forKey: .intensity)
        self.durationType = container.lenient(String.self, forKey: .durationType)
        self.durationValue = container.lenient(Double.self, forKey: .durationValue)
        self.targetType = container.lenient(String.self, forKey: .targetType)
        self.targetValue = container.lenient(Double.self, forKey: .targetValue)
        self.targetValueLow = container.lenient(Double.self, forKey: .targetValueLow)
        self.targetValueHigh = container.lenient(Double.self, forKey: .targetValueHigh)
        self.notes = container.lenient(String.self, forKey: .notes)
        self.equipmentType = container.lenient(String.self, forKey: .equipmentType)
        self.exerciseCategory = container.lenient(String.self, forKey: .exerciseCategory)
        self.exerciseName = container.lenient(String.self, forKey: .exerciseName)
        self.exerciseWeightValue = container.lenient(Double.self, forKey: .exerciseWeightValue)
        self.weightDisplayUnit = container.lenient(String.self, forKey: .weightDisplayUnit)
    }
}
