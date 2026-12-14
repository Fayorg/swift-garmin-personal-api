import Foundation

public struct MovementV2DTO: Codable, Sendable, Hashable {
    public var steps: MovementValueV2DTO?
    public var pushes: MovementValueV2DTO?
    public var floorsAscended: MovementValueV2DTO?
    public var floorsDescended: MovementValueV2DTO?

    public init(
        steps: MovementValueV2DTO? = nil,
        pushes: MovementValueV2DTO? = nil,
        floorsAscended: MovementValueV2DTO? = nil,
        floorsDescended: MovementValueV2DTO? = nil
    ) {
        self.steps = steps
        self.pushes = pushes
        self.floorsAscended = floorsAscended
        self.floorsDescended = floorsDescended
    }

    enum CodingKeys: String, CodingKey {
        case steps
        case pushes
        case floorsAscended
        case floorsDescended
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.steps = container.lenient(MovementValueV2DTO.self, forKey: .steps)
        self.pushes = container.lenient(MovementValueV2DTO.self, forKey: .pushes)
        self.floorsAscended = container.lenient(MovementValueV2DTO.self, forKey: .floorsAscended)
        self.floorsDescended = container.lenient(MovementValueV2DTO.self, forKey: .floorsDescended)
    }
}
