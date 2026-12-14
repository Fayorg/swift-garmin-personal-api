import Foundation

public struct MaxMetDTO: Codable, Sendable, Hashable {
    public var generic: VO2MaxDTO?
    public var cycling: VO2MaxDTO?
    public var rowing: VO2MaxDTO?

    public init(
        generic: VO2MaxDTO? = nil,
        cycling: VO2MaxDTO? = nil,
        rowing: VO2MaxDTO? = nil
    ) {
        self.generic = generic
        self.cycling = cycling
        self.rowing = rowing
    }

    enum CodingKeys: String, CodingKey {
        case generic
        case cycling
        case rowing
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.generic = container.lenient(VO2MaxDTO.self, forKey: .generic)
        self.cycling = container.lenient(VO2MaxDTO.self, forKey: .cycling)
        self.rowing = container.lenient(VO2MaxDTO.self, forKey: .rowing)
    }
}
