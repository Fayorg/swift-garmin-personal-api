import Foundation

public struct HrvDailySummaryDTO: Codable, Sendable, Hashable {
    public var hrvSummaries: [HrvSummaryDTO]?
    public var userProfilePk: Int?

    public init(
        hrvSummaries: [HrvSummaryDTO]? = nil,
        userProfilePk: Int? = nil
    ) {
        self.hrvSummaries = hrvSummaries
        self.userProfilePk = userProfilePk
    }

    enum CodingKeys: String, CodingKey {
        case hrvSummaries
        case userProfilePk
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.hrvSummaries = container.lenientArray(HrvSummaryDTO.self, forKey: .hrvSummaries)
        self.userProfilePk = container.lenient(Int.self, forKey: .userProfilePk)
    }
}
