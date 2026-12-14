import Foundation

public struct MealDTO: Codable, Sendable, Hashable {
    public var defaultMealName: String?
    public var displayOrder: Int?
    public var endTime: LocalTime?
    public var goals: NutritionGoalsDTO?
    public var mealId: Int?
    public var mealIndex: Int?
    public var mealName: String?
    public var startTime: LocalTime?
    public var translated: Bool?

    public init(
        defaultMealName: String? = nil,
        displayOrder: Int? = nil,
        endTime: LocalTime? = nil,
        goals: NutritionGoalsDTO? = nil,
        mealId: Int? = nil,
        mealIndex: Int? = nil,
        mealName: String? = nil,
        startTime: LocalTime? = nil,
        translated: Bool? = nil
    ) {
        self.defaultMealName = defaultMealName
        self.displayOrder = displayOrder
        self.endTime = endTime
        self.goals = goals
        self.mealId = mealId
        self.mealIndex = mealIndex
        self.mealName = mealName
        self.startTime = startTime
        self.translated = translated
    }

    enum CodingKeys: String, CodingKey {
        case defaultMealName
        case displayOrder
        case endTime
        case goals
        case mealId
        case mealIndex
        case mealName
        case startTime
        case translated
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.defaultMealName = container.lenient(String.self, forKey: .defaultMealName)
        self.displayOrder = container.lenient(Int.self, forKey: .displayOrder)
        self.endTime = container.lenient(LocalTime.self, forKey: .endTime)
        self.goals = container.lenient(NutritionGoalsDTO.self, forKey: .goals)
        self.mealId = container.lenient(Int.self, forKey: .mealId)
        self.mealIndex = container.lenient(Int.self, forKey: .mealIndex)
        self.mealName = container.lenient(String.self, forKey: .mealName)
        self.startTime = container.lenient(LocalTime.self, forKey: .startTime)
        self.translated = container.lenient(Bool.self, forKey: .translated)
    }
}
