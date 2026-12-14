import Foundation

public struct FoodMetadataDTO: Codable, Sendable, Hashable {
    public var brandName: String?
    public var customFoodType: String?
    public var foodId: String?
    public var foodImageUrl: String?
    public var foodName: String?
    public var foodType: String?
    public var imageUuid: String?
    public var languageCode: String?
    public var regionCode: String?
    public var source: String?

    public init(
        brandName: String? = nil,
        customFoodType: String? = nil,
        foodId: String? = nil,
        foodImageUrl: String? = nil,
        foodName: String? = nil,
        foodType: String? = nil,
        imageUuid: String? = nil,
        languageCode: String? = nil,
        regionCode: String? = nil,
        source: String? = nil
    ) {
        self.brandName = brandName
        self.customFoodType = customFoodType
        self.foodId = foodId
        self.foodImageUrl = foodImageUrl
        self.foodName = foodName
        self.foodType = foodType
        self.imageUuid = imageUuid
        self.languageCode = languageCode
        self.regionCode = regionCode
        self.source = source
    }

    enum CodingKeys: String, CodingKey {
        case brandName
        case customFoodType
        case foodId
        case foodImageUrl
        case foodName
        case foodType
        case imageUuid
        case languageCode
        case regionCode
        case source
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.brandName = container.lenient(String.self, forKey: .brandName)
        self.customFoodType = container.lenient(String.self, forKey: .customFoodType)
        self.foodId = container.lenient(String.self, forKey: .foodId)
        self.foodImageUrl = container.lenient(String.self, forKey: .foodImageUrl)
        self.foodName = container.lenient(String.self, forKey: .foodName)
        self.foodType = container.lenient(String.self, forKey: .foodType)
        self.imageUuid = container.lenient(String.self, forKey: .imageUuid)
        self.languageCode = container.lenient(String.self, forKey: .languageCode)
        self.regionCode = container.lenient(String.self, forKey: .regionCode)
        self.source = container.lenient(String.self, forKey: .source)
    }
}
