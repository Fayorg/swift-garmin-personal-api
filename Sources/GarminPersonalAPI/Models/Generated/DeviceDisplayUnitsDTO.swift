import Foundation

public struct DeviceDisplayUnitsDTO: Codable, Sendable, Hashable {
    public var distanceDisplayMeasure: String?
    public var elevationDisplayMeasure: String?
    public var speedDisplayMeasure: String?
    public var verticalSpeedDisplayMeasure: String?

    public init(
        distanceDisplayMeasure: String? = nil,
        elevationDisplayMeasure: String? = nil,
        speedDisplayMeasure: String? = nil,
        verticalSpeedDisplayMeasure: String? = nil
    ) {
        self.distanceDisplayMeasure = distanceDisplayMeasure
        self.elevationDisplayMeasure = elevationDisplayMeasure
        self.speedDisplayMeasure = speedDisplayMeasure
        self.verticalSpeedDisplayMeasure = verticalSpeedDisplayMeasure
    }

    enum CodingKeys: String, CodingKey {
        case distanceDisplayMeasure
        case elevationDisplayMeasure
        case speedDisplayMeasure
        case verticalSpeedDisplayMeasure
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.distanceDisplayMeasure = container.lenient(String.self, forKey: .distanceDisplayMeasure)
        self.elevationDisplayMeasure = container.lenient(String.self, forKey: .elevationDisplayMeasure)
        self.speedDisplayMeasure = container.lenient(String.self, forKey: .speedDisplayMeasure)
        self.verticalSpeedDisplayMeasure = container.lenient(String.self, forKey: .verticalSpeedDisplayMeasure)
    }
}
