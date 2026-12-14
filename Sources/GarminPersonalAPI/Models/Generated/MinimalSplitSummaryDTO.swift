import Foundation

public struct MinimalSplitSummaryDTO: Codable, Sendable, Hashable {
    public var noOfSplits: Int?
    public var maxGradeValue: GradeValueDTO?
    public var totalAscent: Double?
    public var duration: Double?
    public var splitType: String?
    public var numClimbSends: Int?
    public var maxElevationGain: Double?
    public var averageElevationGain: Double?
    public var maxDistance: Int?
    public var maxDistanceWithPrecision: Double?
    public var distance: Double?
    public var averageSpeed: Double?
    public var maxSpeed: Double?
    public var mode: String?
    public var numFalls: Int?
    public var avgStress: Double?
    public var avgStressWin: Double?
    public var avgStressLoss: Double?
    public var avgStressDraw: Double?
    public var gamesWon: Int?
    public var gamesNotWon: Int?
    public var gamesAverageWon: Double?
    public var elevationLoss: Double?
    public var maxPackWeight: Int?
    public var avgPackWeight: Int?
    public var maxDuration: Double?
    public var avgReactionTime: Double?
    public var minReactionTime: Double?
    public var avgDistanceToMaxSpeed: Double?
    public var avgStepFrequency: Double?
    public var maxStepFrequency: Double?
    public var avgStepLength: Double?
    public var verticalRatio: Double?
    public var verticalOscillation: Double?
    public var avgGroundContactBalanceLeft: Double?
    public var avgGroundContactTime: Double?
    public var avgStanceTimePercent: Double?

    public init(
        noOfSplits: Int? = nil,
        maxGradeValue: GradeValueDTO? = nil,
        totalAscent: Double? = nil,
        duration: Double? = nil,
        splitType: String? = nil,
        numClimbSends: Int? = nil,
        maxElevationGain: Double? = nil,
        averageElevationGain: Double? = nil,
        maxDistance: Int? = nil,
        maxDistanceWithPrecision: Double? = nil,
        distance: Double? = nil,
        averageSpeed: Double? = nil,
        maxSpeed: Double? = nil,
        mode: String? = nil,
        numFalls: Int? = nil,
        avgStress: Double? = nil,
        avgStressWin: Double? = nil,
        avgStressLoss: Double? = nil,
        avgStressDraw: Double? = nil,
        gamesWon: Int? = nil,
        gamesNotWon: Int? = nil,
        gamesAverageWon: Double? = nil,
        elevationLoss: Double? = nil,
        maxPackWeight: Int? = nil,
        avgPackWeight: Int? = nil,
        maxDuration: Double? = nil,
        avgReactionTime: Double? = nil,
        minReactionTime: Double? = nil,
        avgDistanceToMaxSpeed: Double? = nil,
        avgStepFrequency: Double? = nil,
        maxStepFrequency: Double? = nil,
        avgStepLength: Double? = nil,
        verticalRatio: Double? = nil,
        verticalOscillation: Double? = nil,
        avgGroundContactBalanceLeft: Double? = nil,
        avgGroundContactTime: Double? = nil,
        avgStanceTimePercent: Double? = nil
    ) {
        self.noOfSplits = noOfSplits
        self.maxGradeValue = maxGradeValue
        self.totalAscent = totalAscent
        self.duration = duration
        self.splitType = splitType
        self.numClimbSends = numClimbSends
        self.maxElevationGain = maxElevationGain
        self.averageElevationGain = averageElevationGain
        self.maxDistance = maxDistance
        self.maxDistanceWithPrecision = maxDistanceWithPrecision
        self.distance = distance
        self.averageSpeed = averageSpeed
        self.maxSpeed = maxSpeed
        self.mode = mode
        self.numFalls = numFalls
        self.avgStress = avgStress
        self.avgStressWin = avgStressWin
        self.avgStressLoss = avgStressLoss
        self.avgStressDraw = avgStressDraw
        self.gamesWon = gamesWon
        self.gamesNotWon = gamesNotWon
        self.gamesAverageWon = gamesAverageWon
        self.elevationLoss = elevationLoss
        self.maxPackWeight = maxPackWeight
        self.avgPackWeight = avgPackWeight
        self.maxDuration = maxDuration
        self.avgReactionTime = avgReactionTime
        self.minReactionTime = minReactionTime
        self.avgDistanceToMaxSpeed = avgDistanceToMaxSpeed
        self.avgStepFrequency = avgStepFrequency
        self.maxStepFrequency = maxStepFrequency
        self.avgStepLength = avgStepLength
        self.verticalRatio = verticalRatio
        self.verticalOscillation = verticalOscillation
        self.avgGroundContactBalanceLeft = avgGroundContactBalanceLeft
        self.avgGroundContactTime = avgGroundContactTime
        self.avgStanceTimePercent = avgStanceTimePercent
    }

    enum CodingKeys: String, CodingKey {
        case noOfSplits
        case maxGradeValue
        case totalAscent
        case duration
        case splitType
        case numClimbSends
        case maxElevationGain
        case averageElevationGain
        case maxDistance
        case maxDistanceWithPrecision
        case distance
        case averageSpeed
        case maxSpeed
        case mode
        case numFalls
        case avgStress
        case avgStressWin
        case avgStressLoss
        case avgStressDraw
        case gamesWon
        case gamesNotWon
        case gamesAverageWon
        case elevationLoss
        case maxPackWeight
        case avgPackWeight
        case maxDuration
        case avgReactionTime
        case minReactionTime
        case avgDistanceToMaxSpeed
        case avgStepFrequency
        case maxStepFrequency
        case avgStepLength
        case verticalRatio
        case verticalOscillation
        case avgGroundContactBalanceLeft
        case avgGroundContactTime
        case avgStanceTimePercent
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.noOfSplits = container.lenient(Int.self, forKey: .noOfSplits)
        self.maxGradeValue = container.lenient(GradeValueDTO.self, forKey: .maxGradeValue)
        self.totalAscent = container.lenient(Double.self, forKey: .totalAscent)
        self.duration = container.lenient(Double.self, forKey: .duration)
        self.splitType = container.lenient(String.self, forKey: .splitType)
        self.numClimbSends = container.lenient(Int.self, forKey: .numClimbSends)
        self.maxElevationGain = container.lenient(Double.self, forKey: .maxElevationGain)
        self.averageElevationGain = container.lenient(Double.self, forKey: .averageElevationGain)
        self.maxDistance = container.lenient(Int.self, forKey: .maxDistance)
        self.maxDistanceWithPrecision = container.lenient(Double.self, forKey: .maxDistanceWithPrecision)
        self.distance = container.lenient(Double.self, forKey: .distance)
        self.averageSpeed = container.lenient(Double.self, forKey: .averageSpeed)
        self.maxSpeed = container.lenient(Double.self, forKey: .maxSpeed)
        self.mode = container.lenient(String.self, forKey: .mode)
        self.numFalls = container.lenient(Int.self, forKey: .numFalls)
        self.avgStress = container.lenient(Double.self, forKey: .avgStress)
        self.avgStressWin = container.lenient(Double.self, forKey: .avgStressWin)
        self.avgStressLoss = container.lenient(Double.self, forKey: .avgStressLoss)
        self.avgStressDraw = container.lenient(Double.self, forKey: .avgStressDraw)
        self.gamesWon = container.lenient(Int.self, forKey: .gamesWon)
        self.gamesNotWon = container.lenient(Int.self, forKey: .gamesNotWon)
        self.gamesAverageWon = container.lenient(Double.self, forKey: .gamesAverageWon)
        self.elevationLoss = container.lenient(Double.self, forKey: .elevationLoss)
        self.maxPackWeight = container.lenient(Int.self, forKey: .maxPackWeight)
        self.avgPackWeight = container.lenient(Int.self, forKey: .avgPackWeight)
        self.maxDuration = container.lenient(Double.self, forKey: .maxDuration)
        self.avgReactionTime = container.lenient(Double.self, forKey: .avgReactionTime)
        self.minReactionTime = container.lenient(Double.self, forKey: .minReactionTime)
        self.avgDistanceToMaxSpeed = container.lenient(Double.self, forKey: .avgDistanceToMaxSpeed)
        self.avgStepFrequency = container.lenient(Double.self, forKey: .avgStepFrequency)
        self.maxStepFrequency = container.lenient(Double.self, forKey: .maxStepFrequency)
        self.avgStepLength = container.lenient(Double.self, forKey: .avgStepLength)
        self.verticalRatio = container.lenient(Double.self, forKey: .verticalRatio)
        self.verticalOscillation = container.lenient(Double.self, forKey: .verticalOscillation)
        self.avgGroundContactBalanceLeft = container.lenient(Double.self, forKey: .avgGroundContactBalanceLeft)
        self.avgGroundContactTime = container.lenient(Double.self, forKey: .avgGroundContactTime)
        self.avgStanceTimePercent = container.lenient(Double.self, forKey: .avgStanceTimePercent)
    }
}
