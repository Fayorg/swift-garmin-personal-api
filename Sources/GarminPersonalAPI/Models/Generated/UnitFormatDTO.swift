import Foundation

public struct UnitFormatDTO: Codable, Sendable, Hashable {
    public var formatId: Int?
    public var formatKey: String?
    public var minFraction: Int?
    public var maxFraction: Int?
    public var groupingUsed: Bool?
    public var displayFormat: String?

    public init(
        formatId: Int? = nil,
        formatKey: String? = nil,
        minFraction: Int? = nil,
        maxFraction: Int? = nil,
        groupingUsed: Bool? = nil,
        displayFormat: String? = nil
    ) {
        self.formatId = formatId
        self.formatKey = formatKey
        self.minFraction = minFraction
        self.maxFraction = maxFraction
        self.groupingUsed = groupingUsed
        self.displayFormat = displayFormat
    }

    enum CodingKeys: String, CodingKey {
        case formatId
        case formatKey
        case minFraction
        case maxFraction
        case groupingUsed
        case displayFormat
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.formatId = container.lenient(Int.self, forKey: .formatId)
        self.formatKey = container.lenient(String.self, forKey: .formatKey)
        self.minFraction = container.lenient(Int.self, forKey: .minFraction)
        self.maxFraction = container.lenient(Int.self, forKey: .maxFraction)
        self.groupingUsed = container.lenient(Bool.self, forKey: .groupingUsed)
        self.displayFormat = container.lenient(String.self, forKey: .displayFormat)
    }
}
