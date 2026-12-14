import Foundation

public struct HeartRateZonesDTO: Codable, Sendable, Hashable {
    public var trainingMethod: String?
    public var restingHeartRateUsed: Int?
    public var lactateThresholdHeartRateUsed: Int?
    public var zone1Floor: Int?
    public var zone2Floor: Int?
    public var zone3Floor: Int?
    public var zone4Floor: Int?
    public var zone5Floor: Int?
    public var maxHeartRateUsed: Int?
    public var restingHrAutoUpdateUsed: Bool?
    public var sport: String?

    public init(
        trainingMethod: String? = nil,
        restingHeartRateUsed: Int? = nil,
        lactateThresholdHeartRateUsed: Int? = nil,
        zone1Floor: Int? = nil,
        zone2Floor: Int? = nil,
        zone3Floor: Int? = nil,
        zone4Floor: Int? = nil,
        zone5Floor: Int? = nil,
        maxHeartRateUsed: Int? = nil,
        restingHrAutoUpdateUsed: Bool? = nil,
        sport: String? = nil
    ) {
        self.trainingMethod = trainingMethod
        self.restingHeartRateUsed = restingHeartRateUsed
        self.lactateThresholdHeartRateUsed = lactateThresholdHeartRateUsed
        self.zone1Floor = zone1Floor
        self.zone2Floor = zone2Floor
        self.zone3Floor = zone3Floor
        self.zone4Floor = zone4Floor
        self.zone5Floor = zone5Floor
        self.maxHeartRateUsed = maxHeartRateUsed
        self.restingHrAutoUpdateUsed = restingHrAutoUpdateUsed
        self.sport = sport
    }

    enum CodingKeys: String, CodingKey {
        case trainingMethod
        case restingHeartRateUsed
        case lactateThresholdHeartRateUsed
        case zone1Floor
        case zone2Floor
        case zone3Floor
        case zone4Floor
        case zone5Floor
        case maxHeartRateUsed
        case restingHrAutoUpdateUsed
        case sport
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.trainingMethod = container.lenient(String.self, forKey: .trainingMethod)
        self.restingHeartRateUsed = container.lenient(Int.self, forKey: .restingHeartRateUsed)
        self.lactateThresholdHeartRateUsed = container.lenient(Int.self, forKey: .lactateThresholdHeartRateUsed)
        self.zone1Floor = container.lenient(Int.self, forKey: .zone1Floor)
        self.zone2Floor = container.lenient(Int.self, forKey: .zone2Floor)
        self.zone3Floor = container.lenient(Int.self, forKey: .zone3Floor)
        self.zone4Floor = container.lenient(Int.self, forKey: .zone4Floor)
        self.zone5Floor = container.lenient(Int.self, forKey: .zone5Floor)
        self.maxHeartRateUsed = container.lenient(Int.self, forKey: .maxHeartRateUsed)
        self.restingHrAutoUpdateUsed = container.lenient(Bool.self, forKey: .restingHrAutoUpdateUsed)
        self.sport = container.lenient(String.self, forKey: .sport)
    }
}
