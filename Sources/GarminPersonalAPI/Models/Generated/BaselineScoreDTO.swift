import Foundation

public struct BaselineScoreDTO: Codable, Sendable, Hashable {
    public var lowUpper: Int?
    public var balancedLow: Int?
    public var balancedUpper: Int?
    public var markerValue: Double?

    public init(
        lowUpper: Int? = nil,
        balancedLow: Int? = nil,
        balancedUpper: Int? = nil,
        markerValue: Double? = nil
    ) {
        self.lowUpper = lowUpper
        self.balancedLow = balancedLow
        self.balancedUpper = balancedUpper
        self.markerValue = markerValue
    }

    enum CodingKeys: String, CodingKey {
        case lowUpper
        case balancedLow
        case balancedUpper
        case markerValue
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.lowUpper = container.lenient(Int.self, forKey: .lowUpper)
        self.balancedLow = container.lenient(Int.self, forKey: .balancedLow)
        self.balancedUpper = container.lenient(Int.self, forKey: .balancedUpper)
        self.markerValue = container.lenient(Double.self, forKey: .markerValue)
    }
}
