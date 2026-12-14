import Foundation

public struct ActivityWorkoutDTO: Codable, Sendable, Hashable {
    public var index: Int?
    public var workoutName: String?
    public var timeCreated: String?
    public var sport: String?
    public var manufacturer: String?
    public var multisportSet: Int?
    public var steps: [WorkoutStepDTO]?
    public var workoutPhrase: String?

    public init(
        index: Int? = nil,
        workoutName: String? = nil,
        timeCreated: String? = nil,
        sport: String? = nil,
        manufacturer: String? = nil,
        multisportSet: Int? = nil,
        steps: [WorkoutStepDTO]? = nil,
        workoutPhrase: String? = nil
    ) {
        self.index = index
        self.workoutName = workoutName
        self.timeCreated = timeCreated
        self.sport = sport
        self.manufacturer = manufacturer
        self.multisportSet = multisportSet
        self.steps = steps
        self.workoutPhrase = workoutPhrase
    }

    enum CodingKeys: String, CodingKey {
        case index
        case workoutName
        case timeCreated
        case sport
        case manufacturer
        case multisportSet
        case steps
        case workoutPhrase
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.index = container.lenient(Int.self, forKey: .index)
        self.workoutName = container.lenient(String.self, forKey: .workoutName)
        self.timeCreated = container.lenient(String.self, forKey: .timeCreated)
        self.sport = container.lenient(String.self, forKey: .sport)
        self.manufacturer = container.lenient(String.self, forKey: .manufacturer)
        self.multisportSet = container.lenient(Int.self, forKey: .multisportSet)
        self.steps = container.lenientArray(WorkoutStepDTO.self, forKey: .steps)
        self.workoutPhrase = container.lenient(String.self, forKey: .workoutPhrase)
    }
}
