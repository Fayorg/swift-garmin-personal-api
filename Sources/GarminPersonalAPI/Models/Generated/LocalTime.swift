import Foundation

public struct LocalTime: Codable, Sendable, Hashable {
    public var hour: Int?
    public var minute: Int?
    public var nano: Int?
    public var second: Int?

    public init(
        hour: Int? = nil,
        minute: Int? = nil,
        nano: Int? = nil,
        second: Int? = nil
    ) {
        self.hour = hour
        self.minute = minute
        self.nano = nano
        self.second = second
    }

    enum CodingKeys: String, CodingKey {
        case hour
        case minute
        case nano
        case second
    }

    public init(from decoder: any Decoder) throws {
        if let scalar = ScalarFallback.scalar(from: decoder) {
            self = Self(scalarFallback: scalar)
            return
        }
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.hour = container.lenient(Int.self, forKey: .hour)
        self.minute = container.lenient(Int.self, forKey: .minute)
        self.nano = container.lenient(Int.self, forKey: .nano)
        self.second = container.lenient(Int.self, forKey: .second)
    }
}
