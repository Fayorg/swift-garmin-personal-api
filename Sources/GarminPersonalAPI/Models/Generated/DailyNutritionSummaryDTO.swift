import Foundation

public struct DailyNutritionSummaryDTO: Codable, Sendable, Hashable {
    public var dailyNutritionContent: ThinNutritionContentDTO?
    public var dailyNutritionGoals: NutritionGoalsDTO?
    public var dayEndTime: LocalTime?
    public var dayStartTime: LocalTime?
    public var loggedFoodsWithServingSizes: [FoodDTO]?
    public var mealDate: String?
    public var mealDetails: [MealDetailsDTO]?

    public init(
        dailyNutritionContent: ThinNutritionContentDTO? = nil,
        dailyNutritionGoals: NutritionGoalsDTO? = nil,
        dayEndTime: LocalTime? = nil,
        dayStartTime: LocalTime? = nil,
        loggedFoodsWithServingSizes: [FoodDTO]? = nil,
        mealDate: String? = nil,
        mealDetails: [MealDetailsDTO]? = nil
    ) {
        self.dailyNutritionContent = dailyNutritionContent
        self.dailyNutritionGoals = dailyNutritionGoals
        self.dayEndTime = dayEndTime
        self.dayStartTime = dayStartTime
        self.loggedFoodsWithServingSizes = loggedFoodsWithServingSizes
        self.mealDate = mealDate
        self.mealDetails = mealDetails
    }

    enum CodingKeys: String, CodingKey {
        case dailyNutritionContent
        case dailyNutritionGoals
        case dayEndTime
        case dayStartTime
        case loggedFoodsWithServingSizes
        case mealDate
        case mealDetails
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.dailyNutritionContent = container.lenient(ThinNutritionContentDTO.self, forKey: .dailyNutritionContent)
        self.dailyNutritionGoals = container.lenient(NutritionGoalsDTO.self, forKey: .dailyNutritionGoals)
        self.dayEndTime = container.lenient(LocalTime.self, forKey: .dayEndTime)
        self.dayStartTime = container.lenient(LocalTime.self, forKey: .dayStartTime)
        self.loggedFoodsWithServingSizes = container.lenientArray(FoodDTO.self, forKey: .loggedFoodsWithServingSizes)
        self.mealDate = container.lenient(String.self, forKey: .mealDate)
        self.mealDetails = container.lenientArray(MealDetailsDTO.self, forKey: .mealDetails)
    }
}
