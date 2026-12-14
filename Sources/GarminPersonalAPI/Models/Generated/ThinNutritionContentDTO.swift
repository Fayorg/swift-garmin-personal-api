import Foundation

public struct ThinNutritionContentDTO: Codable, Sendable, Hashable {
    public var calories: Int?
    public var caloriesPercentage: Double?
    public var carbs: Double?
    public var protein: Double?
    public var fat: Double?

    public init(
        calories: Int? = nil,
        caloriesPercentage: Double? = nil,
        carbs: Double? = nil,
        protein: Double? = nil,
        fat: Double? = nil
    ) {
        self.calories = calories
        self.caloriesPercentage = caloriesPercentage
        self.carbs = carbs
        self.protein = protein
        self.fat = fat
    }

    enum CodingKeys: String, CodingKey {
        case calories
        case caloriesPercentage
        case carbs
        case protein
        case fat
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.calories = container.lenient(Int.self, forKey: .calories)
        self.caloriesPercentage = container.lenient(Double.self, forKey: .caloriesPercentage)
        self.carbs = container.lenient(Double.self, forKey: .carbs)
        self.protein = container.lenient(Double.self, forKey: .protein)
        self.fat = container.lenient(Double.self, forKey: .fat)
    }
}
