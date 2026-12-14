import Foundation

public struct MealDetailsDTO: Codable, Sendable, Hashable {
    public var loggedFoods: [LoggedFoodDTO]?
    public var meal: MealDTO?
    public var mealNutritionContent: ThinNutritionContentDTO?
    public var mealNutritionGoals: NutritionGoalsDTO?

    public init(
        loggedFoods: [LoggedFoodDTO]? = nil,
        meal: MealDTO? = nil,
        mealNutritionContent: ThinNutritionContentDTO? = nil,
        mealNutritionGoals: NutritionGoalsDTO? = nil
    ) {
        self.loggedFoods = loggedFoods
        self.meal = meal
        self.mealNutritionContent = mealNutritionContent
        self.mealNutritionGoals = mealNutritionGoals
    }

    enum CodingKeys: String, CodingKey {
        case loggedFoods
        case meal
        case mealNutritionContent
        case mealNutritionGoals
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.loggedFoods = container.lenientArray(LoggedFoodDTO.self, forKey: .loggedFoods)
        self.meal = container.lenient(MealDTO.self, forKey: .meal)
        self.mealNutritionContent = container.lenient(ThinNutritionContentDTO.self, forKey: .mealNutritionContent)
        self.mealNutritionGoals = container.lenient(NutritionGoalsDTO.self, forKey: .mealNutritionGoals)
    }
}
