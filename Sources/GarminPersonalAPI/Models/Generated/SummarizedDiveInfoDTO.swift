import Foundation

public struct SummarizedDiveInfoDTO: Codable, Sendable, Hashable {
    public var weight: Double?
    public var weightUnit: UnitDTO?
    public var visibility: Double?
    public var visibilityUnit: UnitDTO?
    public var surfaceCondition: String?
    public var current: String?
    public var waterType: Int?
    public var waterDensity: Double?
    public var summarizedDiveGases: [SummarizedDiveGasDTO]?
    public var totalSurfaceTime: Int?

    public init(
        weight: Double? = nil,
        weightUnit: UnitDTO? = nil,
        visibility: Double? = nil,
        visibilityUnit: UnitDTO? = nil,
        surfaceCondition: String? = nil,
        current: String? = nil,
        waterType: Int? = nil,
        waterDensity: Double? = nil,
        summarizedDiveGases: [SummarizedDiveGasDTO]? = nil,
        totalSurfaceTime: Int? = nil
    ) {
        self.weight = weight
        self.weightUnit = weightUnit
        self.visibility = visibility
        self.visibilityUnit = visibilityUnit
        self.surfaceCondition = surfaceCondition
        self.current = current
        self.waterType = waterType
        self.waterDensity = waterDensity
        self.summarizedDiveGases = summarizedDiveGases
        self.totalSurfaceTime = totalSurfaceTime
    }

    enum CodingKeys: String, CodingKey {
        case weight
        case weightUnit
        case visibility
        case visibilityUnit
        case surfaceCondition
        case current
        case waterType
        case waterDensity
        case summarizedDiveGases
        case totalSurfaceTime
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.weight = container.lenient(Double.self, forKey: .weight)
        self.weightUnit = container.lenient(UnitDTO.self, forKey: .weightUnit)
        self.visibility = container.lenient(Double.self, forKey: .visibility)
        self.visibilityUnit = container.lenient(UnitDTO.self, forKey: .visibilityUnit)
        self.surfaceCondition = container.lenient(String.self, forKey: .surfaceCondition)
        self.current = container.lenient(String.self, forKey: .current)
        self.waterType = container.lenient(Int.self, forKey: .waterType)
        self.waterDensity = container.lenient(Double.self, forKey: .waterDensity)
        self.summarizedDiveGases = container.lenientArray(SummarizedDiveGasDTO.self, forKey: .summarizedDiveGases)
        self.totalSurfaceTime = container.lenient(Int.self, forKey: .totalSurfaceTime)
    }
}
