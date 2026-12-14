import Foundation

public struct StressV2DTO: Codable, Sendable, Hashable {
    public var avgLevel: Int?
    public var maxLevel: Int?
    public var restProportion: Double?
    public var activityProportion: Double?
    public var uncategorizedProportion: Double?
    public var lowStressProportion: Double?
    public var mediumStressProportion: Double?
    public var highStressProportion: Double?
    public var qualifier: String?
    public var totalDurationInMillis: Int?
    public var restDurationInMillis: Int?
    public var activityDurationInMillis: Int?
    public var uncategorizedDurationInMillis: Int?
    public var lowStressDurationInMillis: Int?
    public var mediumStressDurationInMillis: Int?
    public var highStressDurationInMillis: Int?

    public init(
        avgLevel: Int? = nil,
        maxLevel: Int? = nil,
        restProportion: Double? = nil,
        activityProportion: Double? = nil,
        uncategorizedProportion: Double? = nil,
        lowStressProportion: Double? = nil,
        mediumStressProportion: Double? = nil,
        highStressProportion: Double? = nil,
        qualifier: String? = nil,
        totalDurationInMillis: Int? = nil,
        restDurationInMillis: Int? = nil,
        activityDurationInMillis: Int? = nil,
        uncategorizedDurationInMillis: Int? = nil,
        lowStressDurationInMillis: Int? = nil,
        mediumStressDurationInMillis: Int? = nil,
        highStressDurationInMillis: Int? = nil
    ) {
        self.avgLevel = avgLevel
        self.maxLevel = maxLevel
        self.restProportion = restProportion
        self.activityProportion = activityProportion
        self.uncategorizedProportion = uncategorizedProportion
        self.lowStressProportion = lowStressProportion
        self.mediumStressProportion = mediumStressProportion
        self.highStressProportion = highStressProportion
        self.qualifier = qualifier
        self.totalDurationInMillis = totalDurationInMillis
        self.restDurationInMillis = restDurationInMillis
        self.activityDurationInMillis = activityDurationInMillis
        self.uncategorizedDurationInMillis = uncategorizedDurationInMillis
        self.lowStressDurationInMillis = lowStressDurationInMillis
        self.mediumStressDurationInMillis = mediumStressDurationInMillis
        self.highStressDurationInMillis = highStressDurationInMillis
    }

    enum CodingKeys: String, CodingKey {
        case avgLevel
        case maxLevel
        case restProportion
        case activityProportion
        case uncategorizedProportion
        case lowStressProportion
        case mediumStressProportion
        case highStressProportion
        case qualifier
        case totalDurationInMillis
        case restDurationInMillis
        case activityDurationInMillis
        case uncategorizedDurationInMillis
        case lowStressDurationInMillis
        case mediumStressDurationInMillis
        case highStressDurationInMillis
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.avgLevel = container.lenient(Int.self, forKey: .avgLevel)
        self.maxLevel = container.lenient(Int.self, forKey: .maxLevel)
        self.restProportion = container.lenient(Double.self, forKey: .restProportion)
        self.activityProportion = container.lenient(Double.self, forKey: .activityProportion)
        self.uncategorizedProportion = container.lenient(Double.self, forKey: .uncategorizedProportion)
        self.lowStressProportion = container.lenient(Double.self, forKey: .lowStressProportion)
        self.mediumStressProportion = container.lenient(Double.self, forKey: .mediumStressProportion)
        self.highStressProportion = container.lenient(Double.self, forKey: .highStressProportion)
        self.qualifier = container.lenient(String.self, forKey: .qualifier)
        self.totalDurationInMillis = container.lenient(Int.self, forKey: .totalDurationInMillis)
        self.restDurationInMillis = container.lenient(Int.self, forKey: .restDurationInMillis)
        self.activityDurationInMillis = container.lenient(Int.self, forKey: .activityDurationInMillis)
        self.uncategorizedDurationInMillis = container.lenient(Int.self, forKey: .uncategorizedDurationInMillis)
        self.lowStressDurationInMillis = container.lenient(Int.self, forKey: .lowStressDurationInMillis)
        self.mediumStressDurationInMillis = container.lenient(Int.self, forKey: .mediumStressDurationInMillis)
        self.highStressDurationInMillis = container.lenient(Int.self, forKey: .highStressDurationInMillis)
    }
}
