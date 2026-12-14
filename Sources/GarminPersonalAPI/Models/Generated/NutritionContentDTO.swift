import Foundation

public struct NutritionContentDTO: Codable, Sendable, Hashable {
    public var addedSugars: Double?
    public var calcium: Double?
    public var calories: Int?
    public var carbs: Double?
    public var cholesterol: Double?
    public var fat: Double?
    public var fiber: Double?
    public var iron: Double?
    public var monounsaturatedFat: Double?
    public var numberOfUnits: Double?
    public var polyunsaturatedFat: Double?
    public var potassium: Double?
    public var protein: Double?
    public var saturatedFat: Double?
    public var servingId: String?
    public var servingUnit: String?
    public var sodium: Double?
    public var sugar: Double?
    public var transFat: Double?
    public var unitHasServing: Bool?
    public var vitaminA: Double?
    public var vitaminC: Double?
    public var vitaminD: Double?

    public init(
        addedSugars: Double? = nil,
        calcium: Double? = nil,
        calories: Int? = nil,
        carbs: Double? = nil,
        cholesterol: Double? = nil,
        fat: Double? = nil,
        fiber: Double? = nil,
        iron: Double? = nil,
        monounsaturatedFat: Double? = nil,
        numberOfUnits: Double? = nil,
        polyunsaturatedFat: Double? = nil,
        potassium: Double? = nil,
        protein: Double? = nil,
        saturatedFat: Double? = nil,
        servingId: String? = nil,
        servingUnit: String? = nil,
        sodium: Double? = nil,
        sugar: Double? = nil,
        transFat: Double? = nil,
        unitHasServing: Bool? = nil,
        vitaminA: Double? = nil,
        vitaminC: Double? = nil,
        vitaminD: Double? = nil
    ) {
        self.addedSugars = addedSugars
        self.calcium = calcium
        self.calories = calories
        self.carbs = carbs
        self.cholesterol = cholesterol
        self.fat = fat
        self.fiber = fiber
        self.iron = iron
        self.monounsaturatedFat = monounsaturatedFat
        self.numberOfUnits = numberOfUnits
        self.polyunsaturatedFat = polyunsaturatedFat
        self.potassium = potassium
        self.protein = protein
        self.saturatedFat = saturatedFat
        self.servingId = servingId
        self.servingUnit = servingUnit
        self.sodium = sodium
        self.sugar = sugar
        self.transFat = transFat
        self.unitHasServing = unitHasServing
        self.vitaminA = vitaminA
        self.vitaminC = vitaminC
        self.vitaminD = vitaminD
    }

    enum CodingKeys: String, CodingKey {
        case addedSugars
        case calcium
        case calories
        case carbs
        case cholesterol
        case fat
        case fiber
        case iron
        case monounsaturatedFat
        case numberOfUnits
        case polyunsaturatedFat
        case potassium
        case protein
        case saturatedFat
        case servingId
        case servingUnit
        case sodium
        case sugar
        case transFat
        case unitHasServing
        case vitaminA
        case vitaminC
        case vitaminD
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.addedSugars = container.lenient(Double.self, forKey: .addedSugars)
        self.calcium = container.lenient(Double.self, forKey: .calcium)
        self.calories = container.lenient(Int.self, forKey: .calories)
        self.carbs = container.lenient(Double.self, forKey: .carbs)
        self.cholesterol = container.lenient(Double.self, forKey: .cholesterol)
        self.fat = container.lenient(Double.self, forKey: .fat)
        self.fiber = container.lenient(Double.self, forKey: .fiber)
        self.iron = container.lenient(Double.self, forKey: .iron)
        self.monounsaturatedFat = container.lenient(Double.self, forKey: .monounsaturatedFat)
        self.numberOfUnits = container.lenient(Double.self, forKey: .numberOfUnits)
        self.polyunsaturatedFat = container.lenient(Double.self, forKey: .polyunsaturatedFat)
        self.potassium = container.lenient(Double.self, forKey: .potassium)
        self.protein = container.lenient(Double.self, forKey: .protein)
        self.saturatedFat = container.lenient(Double.self, forKey: .saturatedFat)
        self.servingId = container.lenient(String.self, forKey: .servingId)
        self.servingUnit = container.lenient(String.self, forKey: .servingUnit)
        self.sodium = container.lenient(Double.self, forKey: .sodium)
        self.sugar = container.lenient(Double.self, forKey: .sugar)
        self.transFat = container.lenient(Double.self, forKey: .transFat)
        self.unitHasServing = container.lenient(Bool.self, forKey: .unitHasServing)
        self.vitaminA = container.lenient(Double.self, forKey: .vitaminA)
        self.vitaminC = container.lenient(Double.self, forKey: .vitaminC)
        self.vitaminD = container.lenient(Double.self, forKey: .vitaminD)
    }
}
