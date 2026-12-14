import Foundation

public struct DeviceMetaDataDTO: Codable, Sendable, Hashable {
    public var deviceId: Int?
    public var deviceTypeId: Int?
    public var deviceVersionId: Int?
    public var deviceVersion: String?
    public var deviceName: String?

    public init(
        deviceId: Int? = nil,
        deviceTypeId: Int? = nil,
        deviceVersionId: Int? = nil,
        deviceVersion: String? = nil,
        deviceName: String? = nil
    ) {
        self.deviceId = deviceId
        self.deviceTypeId = deviceTypeId
        self.deviceVersionId = deviceVersionId
        self.deviceVersion = deviceVersion
        self.deviceName = deviceName
    }

    enum CodingKeys: String, CodingKey {
        case deviceId
        case deviceTypeId
        case deviceVersionId
        case deviceVersion
        case deviceName
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.deviceId = container.lenient(Int.self, forKey: .deviceId)
        self.deviceTypeId = container.lenient(Int.self, forKey: .deviceTypeId)
        self.deviceVersionId = container.lenient(Int.self, forKey: .deviceVersionId)
        self.deviceVersion = container.lenient(String.self, forKey: .deviceVersion)
        self.deviceName = container.lenient(String.self, forKey: .deviceName)
    }
}
