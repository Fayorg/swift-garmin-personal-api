import Foundation

public struct DiveInfoDTO: Codable, Sendable, Hashable {
    public var weight: Double?
    public var weightUnit: UnitDTO?
    public var exposureSuit: String?
    public var suitThickness: Double?
    public var visibility: Double?
    public var visibilityUnit: UnitDTO?
    public var surfaceCondition: String?
    public var current: String?
    public var entryType: String?
    public var equipments: String?
    public var buddy: String?
    public var diveSettings: DiveSettingsDTO?
    public var diveGases: [DiveGasDTO]?
    public var totalSurfaceTime: Int?

    public init(
        weight: Double? = nil,
        weightUnit: UnitDTO? = nil,
        exposureSuit: String? = nil,
        suitThickness: Double? = nil,
        visibility: Double? = nil,
        visibilityUnit: UnitDTO? = nil,
        surfaceCondition: String? = nil,
        current: String? = nil,
        entryType: String? = nil,
        equipments: String? = nil,
        buddy: String? = nil,
        diveSettings: DiveSettingsDTO? = nil,
        diveGases: [DiveGasDTO]? = nil,
        totalSurfaceTime: Int? = nil
    ) {
        self.weight = weight
        self.weightUnit = weightUnit
        self.exposureSuit = exposureSuit
        self.suitThickness = suitThickness
        self.visibility = visibility
        self.visibilityUnit = visibilityUnit
        self.surfaceCondition = surfaceCondition
        self.current = current
        self.entryType = entryType
        self.equipments = equipments
        self.buddy = buddy
        self.diveSettings = diveSettings
        self.diveGases = diveGases
        self.totalSurfaceTime = totalSurfaceTime
    }

    enum CodingKeys: String, CodingKey {
        case weight
        case weightUnit
        case exposureSuit
        case suitThickness
        case visibility
        case visibilityUnit
        case surfaceCondition
        case current
        case entryType
        case equipments
        case buddy
        case diveSettings
        case diveGases
        case totalSurfaceTime
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.weight = container.lenient(Double.self, forKey: .weight)
        self.weightUnit = container.lenient(UnitDTO.self, forKey: .weightUnit)
        self.exposureSuit = container.lenient(String.self, forKey: .exposureSuit)
        self.suitThickness = container.lenient(Double.self, forKey: .suitThickness)
        self.visibility = container.lenient(Double.self, forKey: .visibility)
        self.visibilityUnit = container.lenient(UnitDTO.self, forKey: .visibilityUnit)
        self.surfaceCondition = container.lenient(String.self, forKey: .surfaceCondition)
        self.current = container.lenient(String.self, forKey: .current)
        self.entryType = container.lenient(String.self, forKey: .entryType)
        self.equipments = container.lenient(String.self, forKey: .equipments)
        self.buddy = container.lenient(String.self, forKey: .buddy)
        self.diveSettings = container.lenient(DiveSettingsDTO.self, forKey: .diveSettings)
        self.diveGases = container.lenientArray(DiveGasDTO.self, forKey: .diveGases)
        self.totalSurfaceTime = container.lenient(Int.self, forKey: .totalSurfaceTime)
    }
}
