import Foundation

public struct TimeInZoneDTO: Codable, Sendable, Hashable {
    public var zoneNumber: Int?
    public var millisInZone: Int?
    public var zoneLowBoundary: Int?

    public init(
        zoneNumber: Int? = nil,
        millisInZone: Int? = nil,
        zoneLowBoundary: Int? = nil
    ) {
        self.zoneNumber = zoneNumber
        self.millisInZone = millisInZone
        self.zoneLowBoundary = zoneLowBoundary
    }

    enum CodingKeys: String, CodingKey {
        case zoneNumber
        case millisInZone
        case zoneLowBoundary
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.zoneNumber = container.lenient(Int.self, forKey: .zoneNumber)
        self.millisInZone = container.lenient(Int.self, forKey: .millisInZone)
        self.zoneLowBoundary = container.lenient(Int.self, forKey: .zoneLowBoundary)
    }
}
