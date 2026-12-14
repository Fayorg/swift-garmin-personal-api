import Foundation

public struct OverlapCycle: Codable, Sendable, Hashable {
    public var periodLength: Int?
    public var startDate: ConnectDate?

    public init(
        periodLength: Int? = nil,
        startDate: ConnectDate? = nil
    ) {
        self.periodLength = periodLength
        self.startDate = startDate
    }

    enum CodingKeys: String, CodingKey {
        case periodLength
        case startDate
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.periodLength = container.lenient(Int.self, forKey: .periodLength)
        self.startDate = container.lenient(ConnectDate.self, forKey: .startDate)
    }
}
