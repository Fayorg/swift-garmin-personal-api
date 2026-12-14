import Foundation

public struct DiveGasDTO: Codable, Sendable, Hashable {
    public var heliumContent: Int?
    public var oxygenContent: Int?
    public var status: Int?
    public var gasIndex: Int?
    public var volume: Double?
    public var volumeUnit: UnitDTO?
    public var tankType: String?
    public var tankStartingPressure: Double?
    public var tankStartingPressureUnit: UnitDTO?
    public var tankEndingPressure: Double?
    public var tankEndingPressureUnit: UnitDTO?
    public var tankSize: Double?
    public var tankSizeUnit: UnitDTO?
    public var sacRate: Double?
    public var gasMode: Int?

    public init(
        heliumContent: Int? = nil,
        oxygenContent: Int? = nil,
        status: Int? = nil,
        gasIndex: Int? = nil,
        volume: Double? = nil,
        volumeUnit: UnitDTO? = nil,
        tankType: String? = nil,
        tankStartingPressure: Double? = nil,
        tankStartingPressureUnit: UnitDTO? = nil,
        tankEndingPressure: Double? = nil,
        tankEndingPressureUnit: UnitDTO? = nil,
        tankSize: Double? = nil,
        tankSizeUnit: UnitDTO? = nil,
        sacRate: Double? = nil,
        gasMode: Int? = nil
    ) {
        self.heliumContent = heliumContent
        self.oxygenContent = oxygenContent
        self.status = status
        self.gasIndex = gasIndex
        self.volume = volume
        self.volumeUnit = volumeUnit
        self.tankType = tankType
        self.tankStartingPressure = tankStartingPressure
        self.tankStartingPressureUnit = tankStartingPressureUnit
        self.tankEndingPressure = tankEndingPressure
        self.tankEndingPressureUnit = tankEndingPressureUnit
        self.tankSize = tankSize
        self.tankSizeUnit = tankSizeUnit
        self.sacRate = sacRate
        self.gasMode = gasMode
    }

    enum CodingKeys: String, CodingKey {
        case heliumContent
        case oxygenContent
        case status
        case gasIndex
        case volume
        case volumeUnit
        case tankType
        case tankStartingPressure
        case tankStartingPressureUnit
        case tankEndingPressure
        case tankEndingPressureUnit
        case tankSize
        case tankSizeUnit
        case sacRate
        case gasMode
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.heliumContent = container.lenient(Int.self, forKey: .heliumContent)
        self.oxygenContent = container.lenient(Int.self, forKey: .oxygenContent)
        self.status = container.lenient(Int.self, forKey: .status)
        self.gasIndex = container.lenient(Int.self, forKey: .gasIndex)
        self.volume = container.lenient(Double.self, forKey: .volume)
        self.volumeUnit = container.lenient(UnitDTO.self, forKey: .volumeUnit)
        self.tankType = container.lenient(String.self, forKey: .tankType)
        self.tankStartingPressure = container.lenient(Double.self, forKey: .tankStartingPressure)
        self.tankStartingPressureUnit = container.lenient(UnitDTO.self, forKey: .tankStartingPressureUnit)
        self.tankEndingPressure = container.lenient(Double.self, forKey: .tankEndingPressure)
        self.tankEndingPressureUnit = container.lenient(UnitDTO.self, forKey: .tankEndingPressureUnit)
        self.tankSize = container.lenient(Double.self, forKey: .tankSize)
        self.tankSizeUnit = container.lenient(UnitDTO.self, forKey: .tankSizeUnit)
        self.sacRate = container.lenient(Double.self, forKey: .sacRate)
        self.gasMode = container.lenient(Int.self, forKey: .gasMode)
    }
}
