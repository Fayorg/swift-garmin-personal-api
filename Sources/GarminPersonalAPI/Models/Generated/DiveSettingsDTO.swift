import Foundation

public struct DiveSettingsDTO: Codable, Sendable, Hashable {
    public var name: String?
    public var model: Int?
    public var gfLow: Int?
    public var gfHigh: Int?
    public var waterType: Int?
    public var waterDensity: Double?
    public var ccrLowSetpointSwitchMode: Int?
    public var ccrLowSetpoint: Double?
    public var ccrLowSetpointDepth: Double?
    public var ccrHighSetpointSwitchMode: Int?
    public var ccrHighSetpoint: Double?
    public var ccrHighSetpointDepth: Double?

    public init(
        name: String? = nil,
        model: Int? = nil,
        gfLow: Int? = nil,
        gfHigh: Int? = nil,
        waterType: Int? = nil,
        waterDensity: Double? = nil,
        ccrLowSetpointSwitchMode: Int? = nil,
        ccrLowSetpoint: Double? = nil,
        ccrLowSetpointDepth: Double? = nil,
        ccrHighSetpointSwitchMode: Int? = nil,
        ccrHighSetpoint: Double? = nil,
        ccrHighSetpointDepth: Double? = nil
    ) {
        self.name = name
        self.model = model
        self.gfLow = gfLow
        self.gfHigh = gfHigh
        self.waterType = waterType
        self.waterDensity = waterDensity
        self.ccrLowSetpointSwitchMode = ccrLowSetpointSwitchMode
        self.ccrLowSetpoint = ccrLowSetpoint
        self.ccrLowSetpointDepth = ccrLowSetpointDepth
        self.ccrHighSetpointSwitchMode = ccrHighSetpointSwitchMode
        self.ccrHighSetpoint = ccrHighSetpoint
        self.ccrHighSetpointDepth = ccrHighSetpointDepth
    }

    enum CodingKeys: String, CodingKey {
        case name
        case model
        case gfLow
        case gfHigh
        case waterType
        case waterDensity
        case ccrLowSetpointSwitchMode
        case ccrLowSetpoint
        case ccrLowSetpointDepth
        case ccrHighSetpointSwitchMode
        case ccrHighSetpoint
        case ccrHighSetpointDepth
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = container.lenient(String.self, forKey: .name)
        self.model = container.lenient(Int.self, forKey: .model)
        self.gfLow = container.lenient(Int.self, forKey: .gfLow)
        self.gfHigh = container.lenient(Int.self, forKey: .gfHigh)
        self.waterType = container.lenient(Int.self, forKey: .waterType)
        self.waterDensity = container.lenient(Double.self, forKey: .waterDensity)
        self.ccrLowSetpointSwitchMode = container.lenient(Int.self, forKey: .ccrLowSetpointSwitchMode)
        self.ccrLowSetpoint = container.lenient(Double.self, forKey: .ccrLowSetpoint)
        self.ccrLowSetpointDepth = container.lenient(Double.self, forKey: .ccrLowSetpointDepth)
        self.ccrHighSetpointSwitchMode = container.lenient(Int.self, forKey: .ccrHighSetpointSwitchMode)
        self.ccrHighSetpoint = container.lenient(Double.self, forKey: .ccrHighSetpoint)
        self.ccrHighSetpointDepth = container.lenient(Double.self, forKey: .ccrHighSetpointDepth)
    }
}
