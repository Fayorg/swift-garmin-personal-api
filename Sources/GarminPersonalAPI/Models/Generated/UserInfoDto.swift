import Foundation

public struct UserInfoDto: Codable, Sendable, Hashable {
    public var userProfilePk: Int?
    public var displayname: String?
    public var fullname: String?
    public var profileImageUrlLarge: String?
    public var profileImageUrlMedium: String?
    public var profileImageUrlSmall: String?
    public var userPro: Bool?

    public init(
        userProfilePk: Int? = nil,
        displayname: String? = nil,
        fullname: String? = nil,
        profileImageUrlLarge: String? = nil,
        profileImageUrlMedium: String? = nil,
        profileImageUrlSmall: String? = nil,
        userPro: Bool? = nil
    ) {
        self.userProfilePk = userProfilePk
        self.displayname = displayname
        self.fullname = fullname
        self.profileImageUrlLarge = profileImageUrlLarge
        self.profileImageUrlMedium = profileImageUrlMedium
        self.profileImageUrlSmall = profileImageUrlSmall
        self.userPro = userPro
    }

    enum CodingKeys: String, CodingKey {
        case userProfilePk
        case displayname
        case fullname
        case profileImageUrlLarge
        case profileImageUrlMedium
        case profileImageUrlSmall
        case userPro
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userProfilePk = container.lenient(Int.self, forKey: .userProfilePk)
        self.displayname = container.lenient(String.self, forKey: .displayname)
        self.fullname = container.lenient(String.self, forKey: .fullname)
        self.profileImageUrlLarge = container.lenient(String.self, forKey: .profileImageUrlLarge)
        self.profileImageUrlMedium = container.lenient(String.self, forKey: .profileImageUrlMedium)
        self.profileImageUrlSmall = container.lenient(String.self, forKey: .profileImageUrlSmall)
        self.userPro = container.lenient(Bool.self, forKey: .userPro)
    }
}
