import Foundation

public struct DailyWeightSummary: Codable, Sendable, Hashable {
    public var summaryDate: String?
    public var numOfWeightEntries: Int?
    public var minWeight: Double?
    public var maxWeight: Double?
    public var latestWeight: DateWeightDTO?
    public var allWeightMetrics: [DateWeightDTO]?

    public init(
        summaryDate: String? = nil,
        numOfWeightEntries: Int? = nil,
        minWeight: Double? = nil,
        maxWeight: Double? = nil,
        latestWeight: DateWeightDTO? = nil,
        allWeightMetrics: [DateWeightDTO]? = nil
    ) {
        self.summaryDate = summaryDate
        self.numOfWeightEntries = numOfWeightEntries
        self.minWeight = minWeight
        self.maxWeight = maxWeight
        self.latestWeight = latestWeight
        self.allWeightMetrics = allWeightMetrics
    }

    enum CodingKeys: String, CodingKey {
        case summaryDate
        case numOfWeightEntries
        case minWeight
        case maxWeight
        case latestWeight
        case allWeightMetrics
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.summaryDate = container.lenient(String.self, forKey: .summaryDate)
        self.numOfWeightEntries = container.lenient(Int.self, forKey: .numOfWeightEntries)
        self.minWeight = container.lenient(Double.self, forKey: .minWeight)
        self.maxWeight = container.lenient(Double.self, forKey: .maxWeight)
        self.latestWeight = container.lenient(DateWeightDTO.self, forKey: .latestWeight)
        self.allWeightMetrics = container.lenientArray(DateWeightDTO.self, forKey: .allWeightMetrics)
    }
}
