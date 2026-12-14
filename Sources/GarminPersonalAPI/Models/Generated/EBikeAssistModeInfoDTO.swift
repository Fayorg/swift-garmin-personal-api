import Foundation

public struct EBikeAssistModeInfoDTO: Codable, Sendable, Hashable {
    public var ebikeAssistMode: Int?
    public var ebikeAssistModeName: String?

    public init(
        ebikeAssistMode: Int? = nil,
        ebikeAssistModeName: String? = nil
    ) {
        self.ebikeAssistMode = ebikeAssistMode
        self.ebikeAssistModeName = ebikeAssistModeName
    }

    enum CodingKeys: String, CodingKey {
        case ebikeAssistMode
        case ebikeAssistModeName
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.ebikeAssistMode = container.lenient(Int.self, forKey: .ebikeAssistMode)
        self.ebikeAssistModeName = container.lenient(String.self, forKey: .ebikeAssistModeName)
    }
}
