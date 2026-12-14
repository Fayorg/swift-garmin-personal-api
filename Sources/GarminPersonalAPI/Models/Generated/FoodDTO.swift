import Foundation

public struct FoodDTO: Codable, Sendable, Hashable {
    public var foodImages: [FoodImageDTO]?
    public var foodMetaData: FoodMetadataDTO?
    public var isFavorite: Bool?
    public var nutritionContents: [NutritionContentDTO]?

    public init(
        foodImages: [FoodImageDTO]? = nil,
        foodMetaData: FoodMetadataDTO? = nil,
        isFavorite: Bool? = nil,
        nutritionContents: [NutritionContentDTO]? = nil
    ) {
        self.foodImages = foodImages
        self.foodMetaData = foodMetaData
        self.isFavorite = isFavorite
        self.nutritionContents = nutritionContents
    }

    enum CodingKeys: String, CodingKey {
        case foodImages
        case foodMetaData
        case isFavorite
        case nutritionContents
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.foodImages = container.lenientArray(FoodImageDTO.self, forKey: .foodImages)
        self.foodMetaData = container.lenient(FoodMetadataDTO.self, forKey: .foodMetaData)
        self.isFavorite = container.lenient(Bool.self, forKey: .isFavorite)
        self.nutritionContents = container.lenientArray(NutritionContentDTO.self, forKey: .nutritionContents)
    }
}
