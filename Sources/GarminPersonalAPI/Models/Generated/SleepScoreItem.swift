import Foundation

public struct SleepScoreItem: Codable, Sendable, Hashable {
    public var value: Int?
    public var qualifierKey: String?
    public var optimalStart: Double?
    public var optimalEnd: Double?
    public var idealStartInSeconds: Double?
    public var idealEndInSeconds: Double?

    public init(
        value: Int? = nil,
        qualifierKey: String? = nil,
        optimalStart: Double? = nil,
        optimalEnd: Double? = nil,
        idealStartInSeconds: Double? = nil,
        idealEndInSeconds: Double? = nil
    ) {
        self.value = value
        self.qualifierKey = qualifierKey
        self.optimalStart = optimalStart
        self.optimalEnd = optimalEnd
        self.idealStartInSeconds = idealStartInSeconds
        self.idealEndInSeconds = idealEndInSeconds
    }

    enum CodingKeys: String, CodingKey {
        case value
        case qualifierKey
        case optimalStart
        case optimalEnd
        case idealStartInSeconds
        case idealEndInSeconds
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.value = container.lenient(Int.self, forKey: .value)
        self.qualifierKey = container.lenient(String.self, forKey: .qualifierKey)
        self.optimalStart = container.lenient(Double.self, forKey: .optimalStart)
        self.optimalEnd = container.lenient(Double.self, forKey: .optimalEnd)
        self.idealStartInSeconds = container.lenient(Double.self, forKey: .idealStartInSeconds)
        self.idealEndInSeconds = container.lenient(Double.self, forKey: .idealEndInSeconds)
    }
}
