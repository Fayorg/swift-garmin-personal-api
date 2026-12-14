import Foundation

public struct WeightRangeDTO: Codable, Sendable, Hashable {
    public var dailyWeightSummaries: [DailyWeightSummary]?
    public var totalAverage: WeightAverageDTO?
    public var previousDateWeight: DateWeightDTO?
    public var nextDateWeight: DateWeightDTO?

    public init(
        dailyWeightSummaries: [DailyWeightSummary]? = nil,
        totalAverage: WeightAverageDTO? = nil,
        previousDateWeight: DateWeightDTO? = nil,
        nextDateWeight: DateWeightDTO? = nil
    ) {
        self.dailyWeightSummaries = dailyWeightSummaries
        self.totalAverage = totalAverage
        self.previousDateWeight = previousDateWeight
        self.nextDateWeight = nextDateWeight
    }

    enum CodingKeys: String, CodingKey {
        case dailyWeightSummaries
        case totalAverage
        case previousDateWeight
        case nextDateWeight
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.dailyWeightSummaries = container.lenientArray(DailyWeightSummary.self, forKey: .dailyWeightSummaries)
        self.totalAverage = container.lenient(WeightAverageDTO.self, forKey: .totalAverage)
        self.previousDateWeight = container.lenient(DateWeightDTO.self, forKey: .previousDateWeight)
        self.nextDateWeight = container.lenient(DateWeightDTO.self, forKey: .nextDateWeight)
    }
}
