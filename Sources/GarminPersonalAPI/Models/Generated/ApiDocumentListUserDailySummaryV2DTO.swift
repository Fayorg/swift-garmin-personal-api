import Foundation

public struct ApiDocumentListUserDailySummaryV2DTO: Codable, Sendable, Hashable {
    public var data: [UserDailySummaryV2DTO]?

    public init(
        data: [UserDailySummaryV2DTO]? = nil
    ) {
        self.data = data
    }

    enum CodingKeys: String, CodingKey {
        case data
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.data = container.lenientArray(UserDailySummaryV2DTO.self, forKey: .data)
    }
}
