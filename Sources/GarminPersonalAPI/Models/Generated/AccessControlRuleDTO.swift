import Foundation

public struct AccessControlRuleDTO: Codable, Sendable, Hashable {
    public var typeId: Int?
    public var typeKey: String?

    public init(
        typeId: Int? = nil,
        typeKey: String? = nil
    ) {
        self.typeId = typeId
        self.typeKey = typeKey
    }

    enum CodingKeys: String, CodingKey {
        case typeId
        case typeKey
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.typeId = container.lenient(Int.self, forKey: .typeId)
        self.typeKey = container.lenient(String.self, forKey: .typeKey)
    }
}
