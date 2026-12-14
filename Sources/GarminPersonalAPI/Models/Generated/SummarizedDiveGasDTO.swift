import Foundation

public struct SummarizedDiveGasDTO: Codable, Sendable, Hashable {
    public var heliumContent: Int?
    public var oxygenContent: Int?
    public var gasIndex: Int?
    public var gasMode: Int?

    public init(
        heliumContent: Int? = nil,
        oxygenContent: Int? = nil,
        gasIndex: Int? = nil,
        gasMode: Int? = nil
    ) {
        self.heliumContent = heliumContent
        self.oxygenContent = oxygenContent
        self.gasIndex = gasIndex
        self.gasMode = gasMode
    }

    enum CodingKeys: String, CodingKey {
        case heliumContent
        case oxygenContent
        case gasIndex
        case gasMode
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.heliumContent = container.lenient(Int.self, forKey: .heliumContent)
        self.oxygenContent = container.lenient(Int.self, forKey: .oxygenContent)
        self.gasIndex = container.lenient(Int.self, forKey: .gasIndex)
        self.gasMode = container.lenient(Int.self, forKey: .gasMode)
    }
}
