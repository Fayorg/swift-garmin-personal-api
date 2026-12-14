import Foundation

public struct SleepAlignmentDto: Codable, Sendable, Hashable {
    public var userId: Int?
    public var calendarDate: String?
    public var deviceId: Int?
    public var isPreferredActivityTracker: Bool?
    public var sleepNeedBaselineMins: Int?
    public var optimalSleepWindowStartMins: Int?
    public var optimalSleepWindowEndMins: Int?
    public var status: String?
    public var optimalSleepWindowMidpointMins: Int?
    public var lastSleepMidpointMins: Int?

    public init(
        userId: Int? = nil,
        calendarDate: String? = nil,
        deviceId: Int? = nil,
        isPreferredActivityTracker: Bool? = nil,
        sleepNeedBaselineMins: Int? = nil,
        optimalSleepWindowStartMins: Int? = nil,
        optimalSleepWindowEndMins: Int? = nil,
        status: String? = nil,
        optimalSleepWindowMidpointMins: Int? = nil,
        lastSleepMidpointMins: Int? = nil
    ) {
        self.userId = userId
        self.calendarDate = calendarDate
        self.deviceId = deviceId
        self.isPreferredActivityTracker = isPreferredActivityTracker
        self.sleepNeedBaselineMins = sleepNeedBaselineMins
        self.optimalSleepWindowStartMins = optimalSleepWindowStartMins
        self.optimalSleepWindowEndMins = optimalSleepWindowEndMins
        self.status = status
        self.optimalSleepWindowMidpointMins = optimalSleepWindowMidpointMins
        self.lastSleepMidpointMins = lastSleepMidpointMins
    }

    enum CodingKeys: String, CodingKey {
        case userId
        case calendarDate
        case deviceId
        case isPreferredActivityTracker
        case sleepNeedBaselineMins
        case optimalSleepWindowStartMins
        case optimalSleepWindowEndMins
        case status
        case optimalSleepWindowMidpointMins
        case lastSleepMidpointMins
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userId = container.lenient(Int.self, forKey: .userId)
        self.calendarDate = container.lenient(String.self, forKey: .calendarDate)
        self.deviceId = container.lenient(Int.self, forKey: .deviceId)
        self.isPreferredActivityTracker = container.lenient(Bool.self, forKey: .isPreferredActivityTracker)
        self.sleepNeedBaselineMins = container.lenient(Int.self, forKey: .sleepNeedBaselineMins)
        self.optimalSleepWindowStartMins = container.lenient(Int.self, forKey: .optimalSleepWindowStartMins)
        self.optimalSleepWindowEndMins = container.lenient(Int.self, forKey: .optimalSleepWindowEndMins)
        self.status = container.lenient(String.self, forKey: .status)
        self.optimalSleepWindowMidpointMins = container.lenient(Int.self, forKey: .optimalSleepWindowMidpointMins)
        self.lastSleepMidpointMins = container.lenient(Int.self, forKey: .lastSleepMidpointMins)
    }
}
