import Foundation

public struct DailySleepDTO: Codable, Sendable, Hashable {
    public var id: Int?
    public var userProfilePK: Int?
    public var calendarDate: String?
    public var sleepTimeSeconds: Int?
    public var napTimeSeconds: Int?
    public var sleepWindowConfirmed: Bool?
    public var sleepWindowConfirmationType: String?
    public var sleepStartTimestampGMT: Int?
    public var sleepEndTimestampGMT: Int?
    public var sleepStartTimestampLocal: Int?
    public var sleepEndTimestampLocal: Int?
    public var autoSleepStartTimestampGMT: String?
    public var autoSleepEndTimestampGMT: String?
    public var sleepQualityTypePK: String?
    public var sleepResultTypePK: String?
    public var unmeasurableSleepSeconds: Int?
    public var deepSleepSeconds: Int?
    public var lightSleepSeconds: Int?
    public var remSleepSeconds: Int?
    public var awakeSleepSeconds: Int?
    public var deviceRemCapable: Bool?
    public var sleepFromDevice: Bool?
    public var averageSpO2Value: Double?
    public var lowestSpO2Value: Int?
    public var highestSpO2Value: Int?
    public var numberOfEventsBelowThreshold: Int?
    public var averageSpO2HRSleep: Double?
    public var spo2Threshold: Int?
    public var averageRespirationValue: Double?
    public var lowestRespirationValue: Double?
    public var highestRespirationValue: Double?
    public var awakeCount: Int?
    public var avgSleepStress: Double?
    public var ageGroup: String?
    public var avgHeartRate: Double?
    public var sleepScoreFeedback: String?
    public var sleepScoreInsight: String?
    public var sleepScorePersonalizedInsight: String?
    public var sleepScores: [String: SleepScoreItem]?
    public var userNote: String?
    public var kidSleepNote: String?
    public var sleepVersion: Int?
    public var sleepNeed: SleepNeedDTO?
    public var nextSleepNeed: SleepNeedDTO?
    public var dailyNapDTOS: [DailyNapDTO]?
    public var breathingDisruptionSeverity: String?
    public var sleepAlignment: SleepAlignmentDto?
    public var retro: Bool?

    public init(
        id: Int? = nil,
        userProfilePK: Int? = nil,
        calendarDate: String? = nil,
        sleepTimeSeconds: Int? = nil,
        napTimeSeconds: Int? = nil,
        sleepWindowConfirmed: Bool? = nil,
        sleepWindowConfirmationType: String? = nil,
        sleepStartTimestampGMT: Int? = nil,
        sleepEndTimestampGMT: Int? = nil,
        sleepStartTimestampLocal: Int? = nil,
        sleepEndTimestampLocal: Int? = nil,
        autoSleepStartTimestampGMT: String? = nil,
        autoSleepEndTimestampGMT: String? = nil,
        sleepQualityTypePK: String? = nil,
        sleepResultTypePK: String? = nil,
        unmeasurableSleepSeconds: Int? = nil,
        deepSleepSeconds: Int? = nil,
        lightSleepSeconds: Int? = nil,
        remSleepSeconds: Int? = nil,
        awakeSleepSeconds: Int? = nil,
        deviceRemCapable: Bool? = nil,
        sleepFromDevice: Bool? = nil,
        averageSpO2Value: Double? = nil,
        lowestSpO2Value: Int? = nil,
        highestSpO2Value: Int? = nil,
        numberOfEventsBelowThreshold: Int? = nil,
        averageSpO2HRSleep: Double? = nil,
        spo2Threshold: Int? = nil,
        averageRespirationValue: Double? = nil,
        lowestRespirationValue: Double? = nil,
        highestRespirationValue: Double? = nil,
        awakeCount: Int? = nil,
        avgSleepStress: Double? = nil,
        ageGroup: String? = nil,
        avgHeartRate: Double? = nil,
        sleepScoreFeedback: String? = nil,
        sleepScoreInsight: String? = nil,
        sleepScorePersonalizedInsight: String? = nil,
        sleepScores: [String: SleepScoreItem]? = nil,
        userNote: String? = nil,
        kidSleepNote: String? = nil,
        sleepVersion: Int? = nil,
        sleepNeed: SleepNeedDTO? = nil,
        nextSleepNeed: SleepNeedDTO? = nil,
        dailyNapDTOS: [DailyNapDTO]? = nil,
        breathingDisruptionSeverity: String? = nil,
        sleepAlignment: SleepAlignmentDto? = nil,
        retro: Bool? = nil
    ) {
        self.id = id
        self.userProfilePK = userProfilePK
        self.calendarDate = calendarDate
        self.sleepTimeSeconds = sleepTimeSeconds
        self.napTimeSeconds = napTimeSeconds
        self.sleepWindowConfirmed = sleepWindowConfirmed
        self.sleepWindowConfirmationType = sleepWindowConfirmationType
        self.sleepStartTimestampGMT = sleepStartTimestampGMT
        self.sleepEndTimestampGMT = sleepEndTimestampGMT
        self.sleepStartTimestampLocal = sleepStartTimestampLocal
        self.sleepEndTimestampLocal = sleepEndTimestampLocal
        self.autoSleepStartTimestampGMT = autoSleepStartTimestampGMT
        self.autoSleepEndTimestampGMT = autoSleepEndTimestampGMT
        self.sleepQualityTypePK = sleepQualityTypePK
        self.sleepResultTypePK = sleepResultTypePK
        self.unmeasurableSleepSeconds = unmeasurableSleepSeconds
        self.deepSleepSeconds = deepSleepSeconds
        self.lightSleepSeconds = lightSleepSeconds
        self.remSleepSeconds = remSleepSeconds
        self.awakeSleepSeconds = awakeSleepSeconds
        self.deviceRemCapable = deviceRemCapable
        self.sleepFromDevice = sleepFromDevice
        self.averageSpO2Value = averageSpO2Value
        self.lowestSpO2Value = lowestSpO2Value
        self.highestSpO2Value = highestSpO2Value
        self.numberOfEventsBelowThreshold = numberOfEventsBelowThreshold
        self.averageSpO2HRSleep = averageSpO2HRSleep
        self.spo2Threshold = spo2Threshold
        self.averageRespirationValue = averageRespirationValue
        self.lowestRespirationValue = lowestRespirationValue
        self.highestRespirationValue = highestRespirationValue
        self.awakeCount = awakeCount
        self.avgSleepStress = avgSleepStress
        self.ageGroup = ageGroup
        self.avgHeartRate = avgHeartRate
        self.sleepScoreFeedback = sleepScoreFeedback
        self.sleepScoreInsight = sleepScoreInsight
        self.sleepScorePersonalizedInsight = sleepScorePersonalizedInsight
        self.sleepScores = sleepScores
        self.userNote = userNote
        self.kidSleepNote = kidSleepNote
        self.sleepVersion = sleepVersion
        self.sleepNeed = sleepNeed
        self.nextSleepNeed = nextSleepNeed
        self.dailyNapDTOS = dailyNapDTOS
        self.breathingDisruptionSeverity = breathingDisruptionSeverity
        self.sleepAlignment = sleepAlignment
        self.retro = retro
    }

    enum CodingKeys: String, CodingKey {
        case id
        case userProfilePK
        case calendarDate
        case sleepTimeSeconds
        case napTimeSeconds
        case sleepWindowConfirmed
        case sleepWindowConfirmationType
        case sleepStartTimestampGMT
        case sleepEndTimestampGMT
        case sleepStartTimestampLocal
        case sleepEndTimestampLocal
        case autoSleepStartTimestampGMT
        case autoSleepEndTimestampGMT
        case sleepQualityTypePK
        case sleepResultTypePK
        case unmeasurableSleepSeconds
        case deepSleepSeconds
        case lightSleepSeconds
        case remSleepSeconds
        case awakeSleepSeconds
        case deviceRemCapable
        case sleepFromDevice
        case averageSpO2Value
        case lowestSpO2Value
        case highestSpO2Value
        case numberOfEventsBelowThreshold
        case averageSpO2HRSleep
        case spo2Threshold
        case averageRespirationValue
        case lowestRespirationValue
        case highestRespirationValue
        case awakeCount
        case avgSleepStress
        case ageGroup
        case avgHeartRate
        case sleepScoreFeedback
        case sleepScoreInsight
        case sleepScorePersonalizedInsight
        case sleepScores
        case userNote
        case kidSleepNote
        case sleepVersion
        case sleepNeed
        case nextSleepNeed
        case dailyNapDTOS
        case breathingDisruptionSeverity
        case sleepAlignment
        case retro
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = container.lenient(Int.self, forKey: .id)
        self.userProfilePK = container.lenient(Int.self, forKey: .userProfilePK)
        self.calendarDate = container.lenient(String.self, forKey: .calendarDate)
        self.sleepTimeSeconds = container.lenient(Int.self, forKey: .sleepTimeSeconds)
        self.napTimeSeconds = container.lenient(Int.self, forKey: .napTimeSeconds)
        self.sleepWindowConfirmed = container.lenient(Bool.self, forKey: .sleepWindowConfirmed)
        self.sleepWindowConfirmationType = container.lenient(String.self, forKey: .sleepWindowConfirmationType)
        self.sleepStartTimestampGMT = container.lenient(Int.self, forKey: .sleepStartTimestampGMT)
        self.sleepEndTimestampGMT = container.lenient(Int.self, forKey: .sleepEndTimestampGMT)
        self.sleepStartTimestampLocal = container.lenient(Int.self, forKey: .sleepStartTimestampLocal)
        self.sleepEndTimestampLocal = container.lenient(Int.self, forKey: .sleepEndTimestampLocal)
        self.autoSleepStartTimestampGMT = container.lenient(String.self, forKey: .autoSleepStartTimestampGMT)
        self.autoSleepEndTimestampGMT = container.lenient(String.self, forKey: .autoSleepEndTimestampGMT)
        self.sleepQualityTypePK = container.lenient(String.self, forKey: .sleepQualityTypePK)
        self.sleepResultTypePK = container.lenient(String.self, forKey: .sleepResultTypePK)
        self.unmeasurableSleepSeconds = container.lenient(Int.self, forKey: .unmeasurableSleepSeconds)
        self.deepSleepSeconds = container.lenient(Int.self, forKey: .deepSleepSeconds)
        self.lightSleepSeconds = container.lenient(Int.self, forKey: .lightSleepSeconds)
        self.remSleepSeconds = container.lenient(Int.self, forKey: .remSleepSeconds)
        self.awakeSleepSeconds = container.lenient(Int.self, forKey: .awakeSleepSeconds)
        self.deviceRemCapable = container.lenient(Bool.self, forKey: .deviceRemCapable)
        self.sleepFromDevice = container.lenient(Bool.self, forKey: .sleepFromDevice)
        self.averageSpO2Value = container.lenient(Double.self, forKey: .averageSpO2Value)
        self.lowestSpO2Value = container.lenient(Int.self, forKey: .lowestSpO2Value)
        self.highestSpO2Value = container.lenient(Int.self, forKey: .highestSpO2Value)
        self.numberOfEventsBelowThreshold = container.lenient(Int.self, forKey: .numberOfEventsBelowThreshold)
        self.averageSpO2HRSleep = container.lenient(Double.self, forKey: .averageSpO2HRSleep)
        self.spo2Threshold = container.lenient(Int.self, forKey: .spo2Threshold)
        self.averageRespirationValue = container.lenient(Double.self, forKey: .averageRespirationValue)
        self.lowestRespirationValue = container.lenient(Double.self, forKey: .lowestRespirationValue)
        self.highestRespirationValue = container.lenient(Double.self, forKey: .highestRespirationValue)
        self.awakeCount = container.lenient(Int.self, forKey: .awakeCount)
        self.avgSleepStress = container.lenient(Double.self, forKey: .avgSleepStress)
        self.ageGroup = container.lenient(String.self, forKey: .ageGroup)
        self.avgHeartRate = container.lenient(Double.self, forKey: .avgHeartRate)
        self.sleepScoreFeedback = container.lenient(String.self, forKey: .sleepScoreFeedback)
        self.sleepScoreInsight = container.lenient(String.self, forKey: .sleepScoreInsight)
        self.sleepScorePersonalizedInsight = container.lenient(String.self, forKey: .sleepScorePersonalizedInsight)
        self.sleepScores = container.lenientDictionary(SleepScoreItem.self, forKey: .sleepScores)
        self.userNote = container.lenient(String.self, forKey: .userNote)
        self.kidSleepNote = container.lenient(String.self, forKey: .kidSleepNote)
        self.sleepVersion = container.lenient(Int.self, forKey: .sleepVersion)
        self.sleepNeed = container.lenient(SleepNeedDTO.self, forKey: .sleepNeed)
        self.nextSleepNeed = container.lenient(SleepNeedDTO.self, forKey: .nextSleepNeed)
        self.dailyNapDTOS = container.lenientArray(DailyNapDTO.self, forKey: .dailyNapDTOS)
        self.breathingDisruptionSeverity = container.lenient(String.self, forKey: .breathingDisruptionSeverity)
        self.sleepAlignment = container.lenient(SleepAlignmentDto.self, forKey: .sleepAlignment)
        self.retro = container.lenient(Bool.self, forKey: .retro)
    }
}
