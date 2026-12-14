import Foundation

public struct ActivityCommentDTO: Codable, Sendable, Hashable {
    public var conversationCommentUuid: String?
    public var conversationCommentPk: Int?
    public var conversationUuid: String?
    public var activityCommentPk: Int?
    public var authorSocProfilePk: Int?
    public var authorDisplayName: String?
    public var authorFullName: String?
    public var authorUserProfilePk: Int?
    public var authorImageUrl: String?
    public var body: String?
    public var activityId: Int?
    public var activityCommentLikeCount: Int?
    public var requestorCanEdit: Bool?
    public var requestorCanDelete: Bool?
    public var authorPro: Bool?
    public var createDate: String?
    public var lastUpdatedDate: String?
    public var activityCommentLikedByUser: Bool?
    public var activityCommentLikeDisplayNames: [String]?
    public var activityCommentLikeFullNames: [String]?
    public var groupPk: Int?
    public var activityCommentLikeAuthors: [UserInfoDto]?

    public init(
        conversationCommentUuid: String? = nil,
        conversationCommentPk: Int? = nil,
        conversationUuid: String? = nil,
        activityCommentPk: Int? = nil,
        authorSocProfilePk: Int? = nil,
        authorDisplayName: String? = nil,
        authorFullName: String? = nil,
        authorUserProfilePk: Int? = nil,
        authorImageUrl: String? = nil,
        body: String? = nil,
        activityId: Int? = nil,
        activityCommentLikeCount: Int? = nil,
        requestorCanEdit: Bool? = nil,
        requestorCanDelete: Bool? = nil,
        authorPro: Bool? = nil,
        createDate: String? = nil,
        lastUpdatedDate: String? = nil,
        activityCommentLikedByUser: Bool? = nil,
        activityCommentLikeDisplayNames: [String]? = nil,
        activityCommentLikeFullNames: [String]? = nil,
        groupPk: Int? = nil,
        activityCommentLikeAuthors: [UserInfoDto]? = nil
    ) {
        self.conversationCommentUuid = conversationCommentUuid
        self.conversationCommentPk = conversationCommentPk
        self.conversationUuid = conversationUuid
        self.activityCommentPk = activityCommentPk
        self.authorSocProfilePk = authorSocProfilePk
        self.authorDisplayName = authorDisplayName
        self.authorFullName = authorFullName
        self.authorUserProfilePk = authorUserProfilePk
        self.authorImageUrl = authorImageUrl
        self.body = body
        self.activityId = activityId
        self.activityCommentLikeCount = activityCommentLikeCount
        self.requestorCanEdit = requestorCanEdit
        self.requestorCanDelete = requestorCanDelete
        self.authorPro = authorPro
        self.createDate = createDate
        self.lastUpdatedDate = lastUpdatedDate
        self.activityCommentLikedByUser = activityCommentLikedByUser
        self.activityCommentLikeDisplayNames = activityCommentLikeDisplayNames
        self.activityCommentLikeFullNames = activityCommentLikeFullNames
        self.groupPk = groupPk
        self.activityCommentLikeAuthors = activityCommentLikeAuthors
    }

    enum CodingKeys: String, CodingKey {
        case conversationCommentUuid
        case conversationCommentPk
        case conversationUuid
        case activityCommentPk
        case authorSocProfilePk
        case authorDisplayName
        case authorFullName
        case authorUserProfilePk
        case authorImageUrl
        case body
        case activityId
        case activityCommentLikeCount
        case requestorCanEdit
        case requestorCanDelete
        case authorPro
        case createDate
        case lastUpdatedDate
        case activityCommentLikedByUser
        case activityCommentLikeDisplayNames
        case activityCommentLikeFullNames
        case groupPk
        case activityCommentLikeAuthors
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.conversationCommentUuid = container.lenient(String.self, forKey: .conversationCommentUuid)
        self.conversationCommentPk = container.lenient(Int.self, forKey: .conversationCommentPk)
        self.conversationUuid = container.lenient(String.self, forKey: .conversationUuid)
        self.activityCommentPk = container.lenient(Int.self, forKey: .activityCommentPk)
        self.authorSocProfilePk = container.lenient(Int.self, forKey: .authorSocProfilePk)
        self.authorDisplayName = container.lenient(String.self, forKey: .authorDisplayName)
        self.authorFullName = container.lenient(String.self, forKey: .authorFullName)
        self.authorUserProfilePk = container.lenient(Int.self, forKey: .authorUserProfilePk)
        self.authorImageUrl = container.lenient(String.self, forKey: .authorImageUrl)
        self.body = container.lenient(String.self, forKey: .body)
        self.activityId = container.lenient(Int.self, forKey: .activityId)
        self.activityCommentLikeCount = container.lenient(Int.self, forKey: .activityCommentLikeCount)
        self.requestorCanEdit = container.lenient(Bool.self, forKey: .requestorCanEdit)
        self.requestorCanDelete = container.lenient(Bool.self, forKey: .requestorCanDelete)
        self.authorPro = container.lenient(Bool.self, forKey: .authorPro)
        self.createDate = container.lenient(String.self, forKey: .createDate)
        self.lastUpdatedDate = container.lenient(String.self, forKey: .lastUpdatedDate)
        self.activityCommentLikedByUser = container.lenient(Bool.self, forKey: .activityCommentLikedByUser)
        self.activityCommentLikeDisplayNames = container.lenientArray(String.self, forKey: .activityCommentLikeDisplayNames)
        self.activityCommentLikeFullNames = container.lenientArray(String.self, forKey: .activityCommentLikeFullNames)
        self.groupPk = container.lenient(Int.self, forKey: .groupPk)
        self.activityCommentLikeAuthors = container.lenientArray(UserInfoDto.self, forKey: .activityCommentLikeAuthors)
    }
}
