import Foundation

public struct ActivityTypeDTO: Codable, Sendable, Hashable {
    public var typeId: Int?
    public var typeKey: String?
    public var parentTypeId: Int?

    public init(
        typeId: Int? = nil,
        typeKey: String? = nil,
        parentTypeId: Int? = nil
    ) {
        self.typeId = typeId
        self.typeKey = typeKey
        self.parentTypeId = parentTypeId
    }

    enum CodingKeys: String, CodingKey {
        case typeId
        case typeKey
        case parentTypeId
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.typeId = container.lenient(Int.self, forKey: .typeId)
        self.typeKey = container.lenient(String.self, forKey: .typeKey)
        self.parentTypeId = container.lenient(Int.self, forKey: .parentTypeId)
    }
}
