import Foundation

public struct BabyMovementDTO: Codable, Sendable, Hashable {
    public var count: Int?
    public var duration: Int?
    public var movementType: String?
    public var startTimestamp: ConnectTimestamp?

    public init(
        count: Int? = nil,
        duration: Int? = nil,
        movementType: String? = nil,
        startTimestamp: ConnectTimestamp? = nil
    ) {
        self.count = count
        self.duration = duration
        self.movementType = movementType
        self.startTimestamp = startTimestamp
    }

    enum CodingKeys: String, CodingKey {
        case count
        case duration
        case movementType
        case startTimestamp
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.count = container.lenient(Int.self, forKey: .count)
        self.duration = container.lenient(Int.self, forKey: .duration)
        self.movementType = container.lenient(String.self, forKey: .movementType)
        self.startTimestamp = container.lenient(ConnectTimestamp.self, forKey: .startTimestamp)
    }
}
