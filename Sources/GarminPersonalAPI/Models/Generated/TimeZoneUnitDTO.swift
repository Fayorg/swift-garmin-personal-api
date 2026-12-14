import Foundation

public struct TimeZoneUnitDTO: Codable, Sendable, Hashable {
    public var unitId: Int?
    public var unitKey: String?
    public var timeZone: String?

    public init(
        unitId: Int? = nil,
        unitKey: String? = nil,
        timeZone: String? = nil
    ) {
        self.unitId = unitId
        self.unitKey = unitKey
        self.timeZone = timeZone
    }

    enum CodingKeys: String, CodingKey {
        case unitId
        case unitKey
        case timeZone
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.unitId = container.lenient(Int.self, forKey: .unitId)
        self.unitKey = container.lenient(String.self, forKey: .unitKey)
        self.timeZone = container.lenient(String.self, forKey: .timeZone)
    }
}
