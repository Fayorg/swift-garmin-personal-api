import Foundation

public struct DayOfWeekDTO: Codable, Sendable, Hashable {
    public var dayId: Int?
    public var dayName: String?
    public var sortOrder: Int?
    public var isPossibleFirstDay: Bool?

    public init(
        dayId: Int? = nil,
        dayName: String? = nil,
        sortOrder: Int? = nil,
        isPossibleFirstDay: Bool? = nil
    ) {
        self.dayId = dayId
        self.dayName = dayName
        self.sortOrder = sortOrder
        self.isPossibleFirstDay = isPossibleFirstDay
    }

    enum CodingKeys: String, CodingKey {
        case dayId
        case dayName
        case sortOrder
        case isPossibleFirstDay
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.dayId = container.lenient(Int.self, forKey: .dayId)
        self.dayName = container.lenient(String.self, forKey: .dayName)
        self.sortOrder = container.lenient(Int.self, forKey: .sortOrder)
        self.isPossibleFirstDay = container.lenient(Bool.self, forKey: .isPossibleFirstDay)
    }
}
