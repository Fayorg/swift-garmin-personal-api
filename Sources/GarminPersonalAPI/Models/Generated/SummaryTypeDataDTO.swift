import Foundation

public struct SummaryTypeDataDTO: Codable, Sendable, Hashable {
    public var summaryType: String?
    public var minValue: Double?
    public var maxValue: Double?
    public var avgValue: Double?

    public init(
        summaryType: String? = nil,
        minValue: Double? = nil,
        maxValue: Double? = nil,
        avgValue: Double? = nil
    ) {
        self.summaryType = summaryType
        self.minValue = minValue
        self.maxValue = maxValue
        self.avgValue = avgValue
    }

    enum CodingKeys: String, CodingKey {
        case summaryType
        case minValue
        case maxValue
        case avgValue
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.summaryType = container.lenient(String.self, forKey: .summaryType)
        self.minValue = container.lenient(Double.self, forKey: .minValue)
        self.maxValue = container.lenient(Double.self, forKey: .maxValue)
        self.avgValue = container.lenient(Double.self, forKey: .avgValue)
    }
}
