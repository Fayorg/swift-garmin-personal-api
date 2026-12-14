import Foundation

public struct ConnectTimestamp: Codable, Sendable, Hashable {
    public var date: String?
    public var localDate: String?

    public init(
        date: String? = nil,
        localDate: String? = nil
    ) {
        self.date = date
        self.localDate = localDate
    }

    enum CodingKeys: String, CodingKey {
        case date
        case localDate
    }

    public init(from decoder: any Decoder) throws {
        if let scalar = ScalarFallback.scalar(from: decoder) {
            self = Self(scalarFallback: scalar)
            return
        }
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.date = container.lenient(String.self, forKey: .date)
        self.localDate = container.lenient(String.self, forKey: .localDate)
    }
}
