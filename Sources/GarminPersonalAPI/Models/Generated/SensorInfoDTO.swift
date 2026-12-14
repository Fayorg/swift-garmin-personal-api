import Foundation

public struct SensorInfoDTO: Codable, Sendable, Hashable {
    public var manufacturer: String?
    public var serialNumber: Int?
    public var sku: String?
    public var fitProductNumber: Int?
    public var sourceType: String?
    public var antplusDeviceType: String?
    public var localDeviceType: String?
    public var bodyLocation: String?
    public var softwareVersion: Double?
    public var batteryStatus: String?
    public var bleDeviceType: String?
    public var productName: String?
    public var batteryLevel: Int?

    public init(
        manufacturer: String? = nil,
        serialNumber: Int? = nil,
        sku: String? = nil,
        fitProductNumber: Int? = nil,
        sourceType: String? = nil,
        antplusDeviceType: String? = nil,
        localDeviceType: String? = nil,
        bodyLocation: String? = nil,
        softwareVersion: Double? = nil,
        batteryStatus: String? = nil,
        bleDeviceType: String? = nil,
        productName: String? = nil,
        batteryLevel: Int? = nil
    ) {
        self.manufacturer = manufacturer
        self.serialNumber = serialNumber
        self.sku = sku
        self.fitProductNumber = fitProductNumber
        self.sourceType = sourceType
        self.antplusDeviceType = antplusDeviceType
        self.localDeviceType = localDeviceType
        self.bodyLocation = bodyLocation
        self.softwareVersion = softwareVersion
        self.batteryStatus = batteryStatus
        self.bleDeviceType = bleDeviceType
        self.productName = productName
        self.batteryLevel = batteryLevel
    }

    enum CodingKeys: String, CodingKey {
        case manufacturer
        case serialNumber
        case sku
        case fitProductNumber
        case sourceType
        case antplusDeviceType
        case localDeviceType
        case bodyLocation
        case softwareVersion
        case batteryStatus
        case bleDeviceType
        case productName
        case batteryLevel
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.manufacturer = container.lenient(String.self, forKey: .manufacturer)
        self.serialNumber = container.lenient(Int.self, forKey: .serialNumber)
        self.sku = container.lenient(String.self, forKey: .sku)
        self.fitProductNumber = container.lenient(Int.self, forKey: .fitProductNumber)
        self.sourceType = container.lenient(String.self, forKey: .sourceType)
        self.antplusDeviceType = container.lenient(String.self, forKey: .antplusDeviceType)
        self.localDeviceType = container.lenient(String.self, forKey: .localDeviceType)
        self.bodyLocation = container.lenient(String.self, forKey: .bodyLocation)
        self.softwareVersion = container.lenient(Double.self, forKey: .softwareVersion)
        self.batteryStatus = container.lenient(String.self, forKey: .batteryStatus)
        self.bleDeviceType = container.lenient(String.self, forKey: .bleDeviceType)
        self.productName = container.lenient(String.self, forKey: .productName)
        self.batteryLevel = container.lenient(Int.self, forKey: .batteryLevel)
    }
}
