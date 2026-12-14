import Foundation

public struct LoggedFoodDTO: Codable, Sendable, Hashable {
    public var customMealId: Int?
    public var foodImages: [FoodImageDTO]?
    public var foodInactive: Bool?
    public var foodMetaData: FoodMetadataDTO?
    public var id: String?
    public var isFavorite: Bool?
    public var logCategory: String?
    public var logId: String?
    public var logSource: String?
    public var logTimestamp: String?
    public var mealDateTimeWithOffset: String?
    public var mealId: Int?
    public var mealTime: String?
    public var nutritionContent: NutritionContentDTO?
    public var servingQty: Double?
    public var type: String?

    public init(
        customMealId: Int? = nil,
        foodImages: [FoodImageDTO]? = nil,
        foodInactive: Bool? = nil,
        foodMetaData: FoodMetadataDTO? = nil,
        id: String? = nil,
        isFavorite: Bool? = nil,
        logCategory: String? = nil,
        logId: String? = nil,
        logSource: String? = nil,
        logTimestamp: String? = nil,
        mealDateTimeWithOffset: String? = nil,
        mealId: Int? = nil,
        mealTime: String? = nil,
        nutritionContent: NutritionContentDTO? = nil,
        servingQty: Double? = nil,
        type: String? = nil
    ) {
        self.customMealId = customMealId
        self.foodImages = foodImages
        self.foodInactive = foodInactive
        self.foodMetaData = foodMetaData
        self.id = id
        self.isFavorite = isFavorite
        self.logCategory = logCategory
        self.logId = logId
        self.logSource = logSource
        self.logTimestamp = logTimestamp
        self.mealDateTimeWithOffset = mealDateTimeWithOffset
        self.mealId = mealId
        self.mealTime = mealTime
        self.nutritionContent = nutritionContent
        self.servingQty = servingQty
        self.type = type
    }

    enum CodingKeys: String, CodingKey {
        case customMealId
        case foodImages
        case foodInactive
        case foodMetaData
        case id
        case isFavorite
        case logCategory
        case logId
        case logSource
        case logTimestamp
        case mealDateTimeWithOffset
        case mealId
        case mealTime
        case nutritionContent
        case servingQty
        case type
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.customMealId = container.lenient(Int.self, forKey: .customMealId)
        self.foodImages = container.lenientArray(FoodImageDTO.self, forKey: .foodImages)
        self.foodInactive = container.lenient(Bool.self, forKey: .foodInactive)
        self.foodMetaData = container.lenient(FoodMetadataDTO.self, forKey: .foodMetaData)
        self.id = container.lenient(String.self, forKey: .id)
        self.isFavorite = container.lenient(Bool.self, forKey: .isFavorite)
        self.logCategory = container.lenient(String.self, forKey: .logCategory)
        self.logId = container.lenient(String.self, forKey: .logId)
        self.logSource = container.lenient(String.self, forKey: .logSource)
        self.logTimestamp = container.lenient(String.self, forKey: .logTimestamp)
        self.mealDateTimeWithOffset = container.lenient(String.self, forKey: .mealDateTimeWithOffset)
        self.mealId = container.lenient(Int.self, forKey: .mealId)
        self.mealTime = container.lenient(String.self, forKey: .mealTime)
        self.nutritionContent = container.lenient(NutritionContentDTO.self, forKey: .nutritionContent)
        self.servingQty = container.lenient(Double.self, forKey: .servingQty)
        self.type = container.lenient(String.self, forKey: .type)
    }
}
