import Foundation

public struct DailyNapDTO: Codable, Sendable, Hashable {
    public var userProfilePK: Int?
    public var deviceId: Int?
    public var calendarDate: String?
    public var napTimeSec: Int?
    public var napStartTimestampGMT: String?
    public var napEndTimestampGMT: String?
    public var napFeedback: String?
    public var napSource: Int?
    public var napStartTimeOffset: Int?
    public var napEndTimeOffset: Int?
    public var createTimestampGMT: String?
    public var updateTimestampGMT: String?

    public init(
        userProfilePK: Int? = nil,
        deviceId: Int? = nil,
        calendarDate: String? = nil,
        napTimeSec: Int? = nil,
        napStartTimestampGMT: String? = nil,
        napEndTimestampGMT: String? = nil,
        napFeedback: String? = nil,
        napSource: Int? = nil,
        napStartTimeOffset: Int? = nil,
        napEndTimeOffset: Int? = nil,
        createTimestampGMT: String? = nil,
        updateTimestampGMT: String? = nil
    ) {
        self.userProfilePK = userProfilePK
        self.deviceId = deviceId
        self.calendarDate = calendarDate
        self.napTimeSec = napTimeSec
        self.napStartTimestampGMT = napStartTimestampGMT
        self.napEndTimestampGMT = napEndTimestampGMT
        self.napFeedback = napFeedback
        self.napSource = napSource
        self.napStartTimeOffset = napStartTimeOffset
        self.napEndTimeOffset = napEndTimeOffset
        self.createTimestampGMT = createTimestampGMT
        self.updateTimestampGMT = updateTimestampGMT
    }

    enum CodingKeys: String, CodingKey {
        case userProfilePK
        case deviceId
        case calendarDate
        case napTimeSec
        case napStartTimestampGMT
        case napEndTimestampGMT
        case napFeedback
        case napSource
        case napStartTimeOffset
        case napEndTimeOffset
        case createTimestampGMT
        case updateTimestampGMT
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userProfilePK = container.lenient(Int.self, forKey: .userProfilePK)
        self.deviceId = container.lenient(Int.self, forKey: .deviceId)
        self.calendarDate = container.lenient(String.self, forKey: .calendarDate)
        self.napTimeSec = container.lenient(Int.self, forKey: .napTimeSec)
        self.napStartTimestampGMT = container.lenient(String.self, forKey: .napStartTimestampGMT)
        self.napEndTimestampGMT = container.lenient(String.self, forKey: .napEndTimestampGMT)
        self.napFeedback = container.lenient(String.self, forKey: .napFeedback)
        self.napSource = container.lenient(Int.self, forKey: .napSource)
        self.napStartTimeOffset = container.lenient(Int.self, forKey: .napStartTimeOffset)
        self.napEndTimeOffset = container.lenient(Int.self, forKey: .napEndTimeOffset)
        self.createTimestampGMT = container.lenient(String.self, forKey: .createTimestampGMT)
        self.updateTimestampGMT = container.lenient(String.self, forKey: .updateTimestampGMT)
    }
}
