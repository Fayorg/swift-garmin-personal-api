import Foundation

public struct UserDailyHydrationDTO: Codable, Sendable, Hashable {
    public var calendarDate: String?
    public var valueInML: Double?
    public var goalInML: Double?

    public init(
        calendarDate: String? = nil,
        valueInML: Double? = nil,
        goalInML: Double? = nil
    ) {
        self.calendarDate = calendarDate
        self.valueInML = valueInML
        self.goalInML = goalInML
    }

    enum CodingKeys: String, CodingKey {
        case calendarDate
        case valueInML
        case goalInML
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.calendarDate = container.lenient(String.self, forKey: .calendarDate)
        self.valueInML = container.lenient(Double.self, forKey: .valueInML)
        self.goalInML = container.lenient(Double.self, forKey: .goalInML)
    }
}
