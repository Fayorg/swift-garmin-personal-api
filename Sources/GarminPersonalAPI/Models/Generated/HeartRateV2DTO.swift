import Foundation

public struct HeartRateV2DTO: Codable, Sendable, Hashable {
    public var minValue: Int?
    public var maxValue: Int?
    public var restingValue: Int?
    public var alertCount: Int?

    public init(
        minValue: Int? = nil,
        maxValue: Int? = nil,
        restingValue: Int? = nil,
        alertCount: Int? = nil
    ) {
        self.minValue = minValue
        self.maxValue = maxValue
        self.restingValue = restingValue
        self.alertCount = alertCount
    }

    enum CodingKeys: String, CodingKey {
        case minValue
        case maxValue
        case restingValue
        case alertCount
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.minValue = container.lenient(Int.self, forKey: .minValue)
        self.maxValue = container.lenient(Int.self, forKey: .maxValue)
        self.restingValue = container.lenient(Int.self, forKey: .restingValue)
        self.alertCount = container.lenient(Int.self, forKey: .alertCount)
    }
}
