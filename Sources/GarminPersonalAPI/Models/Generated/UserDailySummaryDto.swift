import Foundation

public struct UserDailySummaryDto: Codable, Sendable, Hashable {
    public var userProfileId: Int?
    public var displayName: String?
    public var totalKilocalories: Double?
    public var activeKilocalories: Double?
    public var bmrKilocalories: Double?
    public var consumedKilocalories: Double?
    public var remainingKilocalories: Double?
    public var totalSteps: Int?
    public var netCalorieGoal: Int?
    public var totalDistanceMeters: Int?
    public var wellnessDistanceMeters: Int?
    public var userDailySummaryId: Int?
    public var calendarDate: String?
    public var uuid: String?
    public var dailyStepGoal: Int?
    public var dailyPushesGoal: Int?
    public var totalPushDistance: Int?
    public var totalPushes: Int?
    public var wellnessStartTimeGmt: String?
    public var wellnessStartTimeLocal: String?
    public var wellnessEndTimeGmt: String?
    public var wellnessEndTimeLocal: String?
    public var durationInMilliseconds: Int?
    public var wellnessDescription: String?
    public var highlyActiveSeconds: Int?
    public var activeSeconds: Int?
    public var sedentarySeconds: Int?
    public var sleepingSeconds: Int?
    public var includesWellnessData: Bool?
    public var includesActivityData: Bool?
    public var includesCalorieConsumedData: Bool?
    public var moderateIntensityMinutes: Int?
    public var vigorousIntensityMinutes: Int?
    public var floorsAscendedInMeters: Double?
    public var floorsDescendedInMeters: Double?
    public var floorsAscended: Double?
    public var floorsDescended: Double?
    public var intensityMinutesGoal: Int?
    public var userFloorsAscendedGoal: Int?
    public var minHeartRate: Int?
    public var maxHeartRate: Int?
    public var restingHeartRate: Int?
    public var lastSevenDaysAvgRestingHeartRate: Int?
    public var source: String?
    public var averageStressLevel: Int?
    public var maxStressLevel: Int?
    public var stressDuration: Int?
    public var restStressDuration: Int?
    public var activityStressDuration: Int?
    public var uncategorizedStressDuration: Int?
    public var totalStressDuration: Int?
    public var lowStressDuration: Int?
    public var mediumStressDuration: Int?
    public var highStressDuration: Int?
    public var stressPercentage: Double?
    public var restStressPercentage: Double?
    public var activityStressPercentage: Double?
    public var uncategorizedStressPercentage: Double?
    public var lowStressPercentage: Double?
    public var mediumStressPercentage: Double?
    public var highStressPercentage: Double?
    public var stressQualifier: String?
    public var measurableAwakeDuration: Int?
    public var measurableAsleepDuration: Int?
    public var lastSyncTimestampGMT: String?
    public var minAvgHeartRate: Int?
    public var maxAvgHeartRate: Int?
    public var bodyBatteryChargedValue: Int?
    public var bodyBatteryDrainedValue: Int?
    public var bodyBatteryHighestValue: Int?
    public var bodyBatteryLowestValue: Int?
    public var bodyBatteryMostRecentValue: Int?
    public var bodyBatteryDuringSleep: Int?
    public var bodyBatteryAtWakeTime: Int?
    public var bodyBatteryVersion: Double?
    public var abnormalHeartRateAlertsCount: Int?
    public var averageSpo2: Double?
    public var lowestSpo2: Int?
    public var latestSpo2: Int?
    public var latestSpo2ReadingTimeGmt: String?
    public var latestSpo2ReadingTimeLocal: String?
    public var averageMonitoringEnvironmentAltitude: Double?
    public var bodyBatteryDynamicFeedbackEvent: BodyBatteryDynamicFeedbackEventDTO?
    public var endOfDayBodyBatteryDynamicFeedbackEvent: BodyBatteryDynamicFeedbackEventDTO?
    public var bodyBatteryActivityEventList: [BodyBatteryActivityEventDTO]?
    public var isJetLagDay: Bool?
    public var jetLagTripName: String?
    public var hydrationValueInML: Double?
    public var hydrationGoalInML: Double?
    public var avgWakingRespirationValue: Double?
    public var highestRespirationValue: Double?
    public var lowestRespirationValue: Double?
    public var latestRespirationValue: Double?
    public var latestRespirationTimeGMT: String?
    public var respirationAlgorithmVersion: Int?

    public init(
        userProfileId: Int? = nil,
        displayName: String? = nil,
        totalKilocalories: Double? = nil,
        activeKilocalories: Double? = nil,
        bmrKilocalories: Double? = nil,
        consumedKilocalories: Double? = nil,
        remainingKilocalories: Double? = nil,
        totalSteps: Int? = nil,
        netCalorieGoal: Int? = nil,
        totalDistanceMeters: Int? = nil,
        wellnessDistanceMeters: Int? = nil,
        userDailySummaryId: Int? = nil,
        calendarDate: String? = nil,
        uuid: String? = nil,
        dailyStepGoal: Int? = nil,
        dailyPushesGoal: Int? = nil,
        totalPushDistance: Int? = nil,
        totalPushes: Int? = nil,
        wellnessStartTimeGmt: String? = nil,
        wellnessStartTimeLocal: String? = nil,
        wellnessEndTimeGmt: String? = nil,
        wellnessEndTimeLocal: String? = nil,
        durationInMilliseconds: Int? = nil,
        wellnessDescription: String? = nil,
        highlyActiveSeconds: Int? = nil,
        activeSeconds: Int? = nil,
        sedentarySeconds: Int? = nil,
        sleepingSeconds: Int? = nil,
        includesWellnessData: Bool? = nil,
        includesActivityData: Bool? = nil,
        includesCalorieConsumedData: Bool? = nil,
        moderateIntensityMinutes: Int? = nil,
        vigorousIntensityMinutes: Int? = nil,
        floorsAscendedInMeters: Double? = nil,
        floorsDescendedInMeters: Double? = nil,
        floorsAscended: Double? = nil,
        floorsDescended: Double? = nil,
        intensityMinutesGoal: Int? = nil,
        userFloorsAscendedGoal: Int? = nil,
        minHeartRate: Int? = nil,
        maxHeartRate: Int? = nil,
        restingHeartRate: Int? = nil,
        lastSevenDaysAvgRestingHeartRate: Int? = nil,
        source: String? = nil,
        averageStressLevel: Int? = nil,
        maxStressLevel: Int? = nil,
        stressDuration: Int? = nil,
        restStressDuration: Int? = nil,
        activityStressDuration: Int? = nil,
        uncategorizedStressDuration: Int? = nil,
        totalStressDuration: Int? = nil,
        lowStressDuration: Int? = nil,
        mediumStressDuration: Int? = nil,
        highStressDuration: Int? = nil,
        stressPercentage: Double? = nil,
        restStressPercentage: Double? = nil,
        activityStressPercentage: Double? = nil,
        uncategorizedStressPercentage: Double? = nil,
        lowStressPercentage: Double? = nil,
        mediumStressPercentage: Double? = nil,
        highStressPercentage: Double? = nil,
        stressQualifier: String? = nil,
        measurableAwakeDuration: Int? = nil,
        measurableAsleepDuration: Int? = nil,
        lastSyncTimestampGMT: String? = nil,
        minAvgHeartRate: Int? = nil,
        maxAvgHeartRate: Int? = nil,
        bodyBatteryChargedValue: Int? = nil,
        bodyBatteryDrainedValue: Int? = nil,
        bodyBatteryHighestValue: Int? = nil,
        bodyBatteryLowestValue: Int? = nil,
        bodyBatteryMostRecentValue: Int? = nil,
        bodyBatteryDuringSleep: Int? = nil,
        bodyBatteryAtWakeTime: Int? = nil,
        bodyBatteryVersion: Double? = nil,
        abnormalHeartRateAlertsCount: Int? = nil,
        averageSpo2: Double? = nil,
        lowestSpo2: Int? = nil,
        latestSpo2: Int? = nil,
        latestSpo2ReadingTimeGmt: String? = nil,
        latestSpo2ReadingTimeLocal: String? = nil,
        averageMonitoringEnvironmentAltitude: Double? = nil,
        bodyBatteryDynamicFeedbackEvent: BodyBatteryDynamicFeedbackEventDTO? = nil,
        endOfDayBodyBatteryDynamicFeedbackEvent: BodyBatteryDynamicFeedbackEventDTO? = nil,
        bodyBatteryActivityEventList: [BodyBatteryActivityEventDTO]? = nil,
        isJetLagDay: Bool? = nil,
        jetLagTripName: String? = nil,
        hydrationValueInML: Double? = nil,
        hydrationGoalInML: Double? = nil,
        avgWakingRespirationValue: Double? = nil,
        highestRespirationValue: Double? = nil,
        lowestRespirationValue: Double? = nil,
        latestRespirationValue: Double? = nil,
        latestRespirationTimeGMT: String? = nil,
        respirationAlgorithmVersion: Int? = nil
    ) {
        self.userProfileId = userProfileId
        self.displayName = displayName
        self.totalKilocalories = totalKilocalories
        self.activeKilocalories = activeKilocalories
        self.bmrKilocalories = bmrKilocalories
        self.consumedKilocalories = consumedKilocalories
        self.remainingKilocalories = remainingKilocalories
        self.totalSteps = totalSteps
        self.netCalorieGoal = netCalorieGoal
        self.totalDistanceMeters = totalDistanceMeters
        self.wellnessDistanceMeters = wellnessDistanceMeters
        self.userDailySummaryId = userDailySummaryId
        self.calendarDate = calendarDate
        self.uuid = uuid
        self.dailyStepGoal = dailyStepGoal
        self.dailyPushesGoal = dailyPushesGoal
        self.totalPushDistance = totalPushDistance
        self.totalPushes = totalPushes
        self.wellnessStartTimeGmt = wellnessStartTimeGmt
        self.wellnessStartTimeLocal = wellnessStartTimeLocal
        self.wellnessEndTimeGmt = wellnessEndTimeGmt
        self.wellnessEndTimeLocal = wellnessEndTimeLocal
        self.durationInMilliseconds = durationInMilliseconds
        self.wellnessDescription = wellnessDescription
        self.highlyActiveSeconds = highlyActiveSeconds
        self.activeSeconds = activeSeconds
        self.sedentarySeconds = sedentarySeconds
        self.sleepingSeconds = sleepingSeconds
        self.includesWellnessData = includesWellnessData
        self.includesActivityData = includesActivityData
        self.includesCalorieConsumedData = includesCalorieConsumedData
        self.moderateIntensityMinutes = moderateIntensityMinutes
        self.vigorousIntensityMinutes = vigorousIntensityMinutes
        self.floorsAscendedInMeters = floorsAscendedInMeters
        self.floorsDescendedInMeters = floorsDescendedInMeters
        self.floorsAscended = floorsAscended
        self.floorsDescended = floorsDescended
        self.intensityMinutesGoal = intensityMinutesGoal
        self.userFloorsAscendedGoal = userFloorsAscendedGoal
        self.minHeartRate = minHeartRate
        self.maxHeartRate = maxHeartRate
        self.restingHeartRate = restingHeartRate
        self.lastSevenDaysAvgRestingHeartRate = lastSevenDaysAvgRestingHeartRate
        self.source = source
        self.averageStressLevel = averageStressLevel
        self.maxStressLevel = maxStressLevel
        self.stressDuration = stressDuration
        self.restStressDuration = restStressDuration
        self.activityStressDuration = activityStressDuration
        self.uncategorizedStressDuration = uncategorizedStressDuration
        self.totalStressDuration = totalStressDuration
        self.lowStressDuration = lowStressDuration
        self.mediumStressDuration = mediumStressDuration
        self.highStressDuration = highStressDuration
        self.stressPercentage = stressPercentage
        self.restStressPercentage = restStressPercentage
        self.activityStressPercentage = activityStressPercentage
        self.uncategorizedStressPercentage = uncategorizedStressPercentage
        self.lowStressPercentage = lowStressPercentage
        self.mediumStressPercentage = mediumStressPercentage
        self.highStressPercentage = highStressPercentage
        self.stressQualifier = stressQualifier
        self.measurableAwakeDuration = measurableAwakeDuration
        self.measurableAsleepDuration = measurableAsleepDuration
        self.lastSyncTimestampGMT = lastSyncTimestampGMT
        self.minAvgHeartRate = minAvgHeartRate
        self.maxAvgHeartRate = maxAvgHeartRate
        self.bodyBatteryChargedValue = bodyBatteryChargedValue
        self.bodyBatteryDrainedValue = bodyBatteryDrainedValue
        self.bodyBatteryHighestValue = bodyBatteryHighestValue
        self.bodyBatteryLowestValue = bodyBatteryLowestValue
        self.bodyBatteryMostRecentValue = bodyBatteryMostRecentValue
        self.bodyBatteryDuringSleep = bodyBatteryDuringSleep
        self.bodyBatteryAtWakeTime = bodyBatteryAtWakeTime
        self.bodyBatteryVersion = bodyBatteryVersion
        self.abnormalHeartRateAlertsCount = abnormalHeartRateAlertsCount
        self.averageSpo2 = averageSpo2
        self.lowestSpo2 = lowestSpo2
        self.latestSpo2 = latestSpo2
        self.latestSpo2ReadingTimeGmt = latestSpo2ReadingTimeGmt
        self.latestSpo2ReadingTimeLocal = latestSpo2ReadingTimeLocal
        self.averageMonitoringEnvironmentAltitude = averageMonitoringEnvironmentAltitude
        self.bodyBatteryDynamicFeedbackEvent = bodyBatteryDynamicFeedbackEvent
        self.endOfDayBodyBatteryDynamicFeedbackEvent = endOfDayBodyBatteryDynamicFeedbackEvent
        self.bodyBatteryActivityEventList = bodyBatteryActivityEventList
        self.isJetLagDay = isJetLagDay
        self.jetLagTripName = jetLagTripName
        self.hydrationValueInML = hydrationValueInML
        self.hydrationGoalInML = hydrationGoalInML
        self.avgWakingRespirationValue = avgWakingRespirationValue
        self.highestRespirationValue = highestRespirationValue
        self.lowestRespirationValue = lowestRespirationValue
        self.latestRespirationValue = latestRespirationValue
        self.latestRespirationTimeGMT = latestRespirationTimeGMT
        self.respirationAlgorithmVersion = respirationAlgorithmVersion
    }

    enum CodingKeys: String, CodingKey {
        case userProfileId
        case displayName
        case totalKilocalories
        case activeKilocalories
        case bmrKilocalories
        case consumedKilocalories
        case remainingKilocalories
        case totalSteps
        case netCalorieGoal
        case totalDistanceMeters
        case wellnessDistanceMeters
        case userDailySummaryId
        case calendarDate
        case uuid
        case dailyStepGoal
        case dailyPushesGoal
        case totalPushDistance
        case totalPushes
        case wellnessStartTimeGmt
        case wellnessStartTimeLocal
        case wellnessEndTimeGmt
        case wellnessEndTimeLocal
        case durationInMilliseconds
        case wellnessDescription
        case highlyActiveSeconds
        case activeSeconds
        case sedentarySeconds
        case sleepingSeconds
        case includesWellnessData
        case includesActivityData
        case includesCalorieConsumedData
        case moderateIntensityMinutes
        case vigorousIntensityMinutes
        case floorsAscendedInMeters
        case floorsDescendedInMeters
        case floorsAscended
        case floorsDescended
        case intensityMinutesGoal
        case userFloorsAscendedGoal
        case minHeartRate
        case maxHeartRate
        case restingHeartRate
        case lastSevenDaysAvgRestingHeartRate
        case source
        case averageStressLevel
        case maxStressLevel
        case stressDuration
        case restStressDuration
        case activityStressDuration
        case uncategorizedStressDuration
        case totalStressDuration
        case lowStressDuration
        case mediumStressDuration
        case highStressDuration
        case stressPercentage
        case restStressPercentage
        case activityStressPercentage
        case uncategorizedStressPercentage
        case lowStressPercentage
        case mediumStressPercentage
        case highStressPercentage
        case stressQualifier
        case measurableAwakeDuration
        case measurableAsleepDuration
        case lastSyncTimestampGMT
        case minAvgHeartRate
        case maxAvgHeartRate
        case bodyBatteryChargedValue
        case bodyBatteryDrainedValue
        case bodyBatteryHighestValue
        case bodyBatteryLowestValue
        case bodyBatteryMostRecentValue
        case bodyBatteryDuringSleep
        case bodyBatteryAtWakeTime
        case bodyBatteryVersion
        case abnormalHeartRateAlertsCount
        case averageSpo2
        case lowestSpo2
        case latestSpo2
        case latestSpo2ReadingTimeGmt
        case latestSpo2ReadingTimeLocal
        case averageMonitoringEnvironmentAltitude
        case bodyBatteryDynamicFeedbackEvent
        case endOfDayBodyBatteryDynamicFeedbackEvent
        case bodyBatteryActivityEventList
        case isJetLagDay
        case jetLagTripName
        case hydrationValueInML
        case hydrationGoalInML
        case avgWakingRespirationValue
        case highestRespirationValue
        case lowestRespirationValue
        case latestRespirationValue
        case latestRespirationTimeGMT
        case respirationAlgorithmVersion
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.userProfileId = container.lenient(Int.self, forKey: .userProfileId)
        self.displayName = container.lenient(String.self, forKey: .displayName)
        self.totalKilocalories = container.lenient(Double.self, forKey: .totalKilocalories)
        self.activeKilocalories = container.lenient(Double.self, forKey: .activeKilocalories)
        self.bmrKilocalories = container.lenient(Double.self, forKey: .bmrKilocalories)
        self.consumedKilocalories = container.lenient(Double.self, forKey: .consumedKilocalories)
        self.remainingKilocalories = container.lenient(Double.self, forKey: .remainingKilocalories)
        self.totalSteps = container.lenient(Int.self, forKey: .totalSteps)
        self.netCalorieGoal = container.lenient(Int.self, forKey: .netCalorieGoal)
        self.totalDistanceMeters = container.lenient(Int.self, forKey: .totalDistanceMeters)
        self.wellnessDistanceMeters = container.lenient(Int.self, forKey: .wellnessDistanceMeters)
        self.userDailySummaryId = container.lenient(Int.self, forKey: .userDailySummaryId)
        self.calendarDate = container.lenient(String.self, forKey: .calendarDate)
        self.uuid = container.lenient(String.self, forKey: .uuid)
        self.dailyStepGoal = container.lenient(Int.self, forKey: .dailyStepGoal)
        self.dailyPushesGoal = container.lenient(Int.self, forKey: .dailyPushesGoal)
        self.totalPushDistance = container.lenient(Int.self, forKey: .totalPushDistance)
        self.totalPushes = container.lenient(Int.self, forKey: .totalPushes)
        self.wellnessStartTimeGmt = container.lenient(String.self, forKey: .wellnessStartTimeGmt)
        self.wellnessStartTimeLocal = container.lenient(String.self, forKey: .wellnessStartTimeLocal)
        self.wellnessEndTimeGmt = container.lenient(String.self, forKey: .wellnessEndTimeGmt)
        self.wellnessEndTimeLocal = container.lenient(String.self, forKey: .wellnessEndTimeLocal)
        self.durationInMilliseconds = container.lenient(Int.self, forKey: .durationInMilliseconds)
        self.wellnessDescription = container.lenient(String.self, forKey: .wellnessDescription)
        self.highlyActiveSeconds = container.lenient(Int.self, forKey: .highlyActiveSeconds)
        self.activeSeconds = container.lenient(Int.self, forKey: .activeSeconds)
        self.sedentarySeconds = container.lenient(Int.self, forKey: .sedentarySeconds)
        self.sleepingSeconds = container.lenient(Int.self, forKey: .sleepingSeconds)
        self.includesWellnessData = container.lenient(Bool.self, forKey: .includesWellnessData)
        self.includesActivityData = container.lenient(Bool.self, forKey: .includesActivityData)
        self.includesCalorieConsumedData = container.lenient(Bool.self, forKey: .includesCalorieConsumedData)
        self.moderateIntensityMinutes = container.lenient(Int.self, forKey: .moderateIntensityMinutes)
        self.vigorousIntensityMinutes = container.lenient(Int.self, forKey: .vigorousIntensityMinutes)
        self.floorsAscendedInMeters = container.lenient(Double.self, forKey: .floorsAscendedInMeters)
        self.floorsDescendedInMeters = container.lenient(Double.self, forKey: .floorsDescendedInMeters)
        self.floorsAscended = container.lenient(Double.self, forKey: .floorsAscended)
        self.floorsDescended = container.lenient(Double.self, forKey: .floorsDescended)
        self.intensityMinutesGoal = container.lenient(Int.self, forKey: .intensityMinutesGoal)
        self.userFloorsAscendedGoal = container.lenient(Int.self, forKey: .userFloorsAscendedGoal)
        self.minHeartRate = container.lenient(Int.self, forKey: .minHeartRate)
        self.maxHeartRate = container.lenient(Int.self, forKey: .maxHeartRate)
        self.restingHeartRate = container.lenient(Int.self, forKey: .restingHeartRate)
        self.lastSevenDaysAvgRestingHeartRate = container.lenient(Int.self, forKey: .lastSevenDaysAvgRestingHeartRate)
        self.source = container.lenient(String.self, forKey: .source)
        self.averageStressLevel = container.lenient(Int.self, forKey: .averageStressLevel)
        self.maxStressLevel = container.lenient(Int.self, forKey: .maxStressLevel)
        self.stressDuration = container.lenient(Int.self, forKey: .stressDuration)
        self.restStressDuration = container.lenient(Int.self, forKey: .restStressDuration)
        self.activityStressDuration = container.lenient(Int.self, forKey: .activityStressDuration)
        self.uncategorizedStressDuration = container.lenient(Int.self, forKey: .uncategorizedStressDuration)
        self.totalStressDuration = container.lenient(Int.self, forKey: .totalStressDuration)
        self.lowStressDuration = container.lenient(Int.self, forKey: .lowStressDuration)
        self.mediumStressDuration = container.lenient(Int.self, forKey: .mediumStressDuration)
        self.highStressDuration = container.lenient(Int.self, forKey: .highStressDuration)
        self.stressPercentage = container.lenient(Double.self, forKey: .stressPercentage)
        self.restStressPercentage = container.lenient(Double.self, forKey: .restStressPercentage)
        self.activityStressPercentage = container.lenient(Double.self, forKey: .activityStressPercentage)
        self.uncategorizedStressPercentage = container.lenient(Double.self, forKey: .uncategorizedStressPercentage)
        self.lowStressPercentage = container.lenient(Double.self, forKey: .lowStressPercentage)
        self.mediumStressPercentage = container.lenient(Double.self, forKey: .mediumStressPercentage)
        self.highStressPercentage = container.lenient(Double.self, forKey: .highStressPercentage)
        self.stressQualifier = container.lenient(String.self, forKey: .stressQualifier)
        self.measurableAwakeDuration = container.lenient(Int.self, forKey: .measurableAwakeDuration)
        self.measurableAsleepDuration = container.lenient(Int.self, forKey: .measurableAsleepDuration)
        self.lastSyncTimestampGMT = container.lenient(String.self, forKey: .lastSyncTimestampGMT)
        self.minAvgHeartRate = container.lenient(Int.self, forKey: .minAvgHeartRate)
        self.maxAvgHeartRate = container.lenient(Int.self, forKey: .maxAvgHeartRate)
        self.bodyBatteryChargedValue = container.lenient(Int.self, forKey: .bodyBatteryChargedValue)
        self.bodyBatteryDrainedValue = container.lenient(Int.self, forKey: .bodyBatteryDrainedValue)
        self.bodyBatteryHighestValue = container.lenient(Int.self, forKey: .bodyBatteryHighestValue)
        self.bodyBatteryLowestValue = container.lenient(Int.self, forKey: .bodyBatteryLowestValue)
        self.bodyBatteryMostRecentValue = container.lenient(Int.self, forKey: .bodyBatteryMostRecentValue)
        self.bodyBatteryDuringSleep = container.lenient(Int.self, forKey: .bodyBatteryDuringSleep)
        self.bodyBatteryAtWakeTime = container.lenient(Int.self, forKey: .bodyBatteryAtWakeTime)
        self.bodyBatteryVersion = container.lenient(Double.self, forKey: .bodyBatteryVersion)
        self.abnormalHeartRateAlertsCount = container.lenient(Int.self, forKey: .abnormalHeartRateAlertsCount)
        self.averageSpo2 = container.lenient(Double.self, forKey: .averageSpo2)
        self.lowestSpo2 = container.lenient(Int.self, forKey: .lowestSpo2)
        self.latestSpo2 = container.lenient(Int.self, forKey: .latestSpo2)
        self.latestSpo2ReadingTimeGmt = container.lenient(String.self, forKey: .latestSpo2ReadingTimeGmt)
        self.latestSpo2ReadingTimeLocal = container.lenient(String.self, forKey: .latestSpo2ReadingTimeLocal)
        self.averageMonitoringEnvironmentAltitude = container.lenient(Double.self, forKey: .averageMonitoringEnvironmentAltitude)
        self.bodyBatteryDynamicFeedbackEvent = container.lenient(BodyBatteryDynamicFeedbackEventDTO.self, forKey: .bodyBatteryDynamicFeedbackEvent)
        self.endOfDayBodyBatteryDynamicFeedbackEvent = container.lenient(BodyBatteryDynamicFeedbackEventDTO.self, forKey: .endOfDayBodyBatteryDynamicFeedbackEvent)
        self.bodyBatteryActivityEventList = container.lenientArray(BodyBatteryActivityEventDTO.self, forKey: .bodyBatteryActivityEventList)
        self.isJetLagDay = container.lenient(Bool.self, forKey: .isJetLagDay)
        self.jetLagTripName = container.lenient(String.self, forKey: .jetLagTripName)
        self.hydrationValueInML = container.lenient(Double.self, forKey: .hydrationValueInML)
        self.hydrationGoalInML = container.lenient(Double.self, forKey: .hydrationGoalInML)
        self.avgWakingRespirationValue = container.lenient(Double.self, forKey: .avgWakingRespirationValue)
        self.highestRespirationValue = container.lenient(Double.self, forKey: .highestRespirationValue)
        self.lowestRespirationValue = container.lenient(Double.self, forKey: .lowestRespirationValue)
        self.latestRespirationValue = container.lenient(Double.self, forKey: .latestRespirationValue)
        self.latestRespirationTimeGMT = container.lenient(String.self, forKey: .latestRespirationTimeGMT)
        self.respirationAlgorithmVersion = container.lenient(Int.self, forKey: .respirationAlgorithmVersion)
    }
}
