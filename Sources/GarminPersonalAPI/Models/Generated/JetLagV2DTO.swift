import Foundation

public struct JetLagV2DTO: Codable, Sendable, Hashable {
    public var tripName: String?

    public init(
        tripName: String? = nil
    ) {
        self.tripName = tripName
    }

    enum CodingKeys: String, CodingKey {
        case tripName
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.tripName = container.lenient(String.self, forKey: .tripName)
    }
}
