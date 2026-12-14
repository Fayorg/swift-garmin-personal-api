import Foundation

public struct MultiValueWellnessChartItemDTO: Codable, Sendable, Hashable {
    public var calendarDate: String?
    public var values: [String: Double]?

    public init(
        calendarDate: String? = nil,
        values: [String: Double]? = nil
    ) {
        self.calendarDate = calendarDate
        self.values = values
    }

    enum CodingKeys: String, CodingKey {
        case calendarDate
        case values
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.calendarDate = container.lenient(String.self, forKey: .calendarDate)
        self.values = container.lenientDictionary(Double.self, forKey: .values)
    }
}
