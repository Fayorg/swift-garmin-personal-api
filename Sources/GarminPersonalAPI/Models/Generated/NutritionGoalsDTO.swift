import Foundation

public struct NutritionGoalsDTO: Codable, Sendable, Hashable {
    public var adjustedCalories: Int?
    public var adjustedCarbs: Double?
    public var adjustedFat: Double?
    public var adjustedProtein: Double?
    public var calories: Int?
    public var carbs: Double?
    public var fat: Double?
    public var protein: Double?

    public init(
        adjustedCalories: Int? = nil,
        adjustedCarbs: Double? = nil,
        adjustedFat: Double? = nil,
        adjustedProtein: Double? = nil,
        calories: Int? = nil,
        carbs: Double? = nil,
        fat: Double? = nil,
        protein: Double? = nil
    ) {
        self.adjustedCalories = adjustedCalories
        self.adjustedCarbs = adjustedCarbs
        self.adjustedFat = adjustedFat
        self.adjustedProtein = adjustedProtein
        self.calories = calories
        self.carbs = carbs
        self.fat = fat
        self.protein = protein
    }

    enum CodingKeys: String, CodingKey {
        case adjustedCalories
        case adjustedCarbs
        case adjustedFat
        case adjustedProtein
        case calories
        case carbs
        case fat
        case protein
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.adjustedCalories = container.lenient(Int.self, forKey: .adjustedCalories)
        self.adjustedCarbs = container.lenient(Double.self, forKey: .adjustedCarbs)
        self.adjustedFat = container.lenient(Double.self, forKey: .adjustedFat)
        self.adjustedProtein = container.lenient(Double.self, forKey: .adjustedProtein)
        self.calories = container.lenient(Int.self, forKey: .calories)
        self.carbs = container.lenient(Double.self, forKey: .carbs)
        self.fat = container.lenient(Double.self, forKey: .fat)
        self.protein = container.lenient(Double.self, forKey: .protein)
    }
}
