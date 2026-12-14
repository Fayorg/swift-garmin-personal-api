import Foundation

public struct MenstrualCycleAnalysisDTO: Codable, Sendable, Hashable {
    public var cycleTypeAnalysis: CycleTypeAnalysisDTO?
    public var perimenopauseDetected: Bool?

    public init(
        cycleTypeAnalysis: CycleTypeAnalysisDTO? = nil,
        perimenopauseDetected: Bool? = nil
    ) {
        self.cycleTypeAnalysis = cycleTypeAnalysis
        self.perimenopauseDetected = perimenopauseDetected
    }

    enum CodingKeys: String, CodingKey {
        case cycleTypeAnalysis
        case perimenopauseDetected
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.cycleTypeAnalysis = container.lenient(CycleTypeAnalysisDTO.self, forKey: .cycleTypeAnalysis)
        self.perimenopauseDetected = container.lenient(Bool.self, forKey: .perimenopauseDetected)
    }
}
