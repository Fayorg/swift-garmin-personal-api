import Foundation

public struct VO2MaxDTO: Codable, Sendable, Hashable {
    public var calendarDate: String?
    public var vo2MaxPreciseValue: Double?
    public var vo2MaxValue: Double?
    public var sport: String?
    public var subSport: String?

    public init(
        calendarDate: String? = nil,
        vo2MaxPreciseValue: Double? = nil,
        vo2MaxValue: Double? = nil,
        sport: String? = nil,
        subSport: String? = nil
    ) {
        self.calendarDate = calendarDate
        self.vo2MaxPreciseValue = vo2MaxPreciseValue
        self.vo2MaxValue = vo2MaxValue
        self.sport = sport
        self.subSport = subSport
    }

    enum CodingKeys: String, CodingKey {
        case calendarDate
        case vo2MaxPreciseValue
        case vo2MaxValue
        case sport
        case subSport
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.calendarDate = container.lenient(String.self, forKey: .calendarDate)
        self.vo2MaxPreciseValue = container.lenient(Double.self, forKey: .vo2MaxPreciseValue)
        self.vo2MaxValue = container.lenient(Double.self, forKey: .vo2MaxValue)
        self.sport = container.lenient(String.self, forKey: .sport)
        self.subSport = container.lenient(String.self, forKey: .subSport)
    }
}
