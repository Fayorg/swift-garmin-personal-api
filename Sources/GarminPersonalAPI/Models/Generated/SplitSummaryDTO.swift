import Foundation

public struct SplitSummaryDTO: Codable, Sendable, Hashable {
    public var startTimeLocal: String?
    public var startTimeGMT: String?
    public var startLatitude: Double?
    public var startLongitude: Double?
    public var distance: Double?
    public var duration: Double?
    public var movingDuration: Double?
    public var elapsedDuration: Double?
    public var elevationGain: Double?
    public var elevationLoss: Double?
    public var maxElevation: Double?
    public var minElevation: Double?
    public var avgElevation: Double?
    public var averageSpeed: Double?
    public var averageMovingSpeed: Double?
    public var maxSpeed: Double?
    public var calories: Double?
    public var bmrCalories: Double?
    public var averageHR: Double?
    public var maxHR: Double?
    public var minHR: Double?
    public var averageRunCadence: Double?
    public var maxRunCadence: Double?
    public var maxLapAvgRunCadence: Double?
    public var averageBikeCadence: Double?
    public var maxBikeCadence: Double?
    public var averageSwimCadence: Double?
    public var maxSwimCadence: Double?
    public var averageTemperature: Double?
    public var maxTemperature: Double?
    public var minTemperature: Double?
    public var averagePower: Double?
    public var maxPower: Double?
    public var maxPowerTwentyMinutes: Double?
    public var minPower: Double?
    public var normalizedPower: Double?
    public var functionalThresholdPower: Double?
    public var totalWork: Double?
    public var leftBalance: Double?
    public var rightBalance: Double?
    public var leftTorqueEffectiveness: Double?
    public var rightTorqueEffectiveness: Double?
    public var leftPedalSmoothness: Double?
    public var rightPedalSmoothness: Double?
    public var groundContactTime: Double?
    public var groundContactBalanceLeft: Double?
    public var strideLength: Double?
    public var verticalOscillation: Double?
    public var trainingEffect: Double?
    public var anaerobicTrainingEffect: Double?
    public var aerobicTrainingEffectMessage: String?
    public var anaerobicTrainingEffectMessage: String?
    public var trainingStressScore: Double?
    public var intensityFactor: Double?
    public var poolLength: Double?
    public var numberOfActiveLengths: Int?
    public var unitOfPoolLength: UnitDTO?
    public var totalNumberOfStrokes: Int?
    public var averageStrokes: Double?
    public var minimumStrokes: Double?
    public var averageSWOLF: Double?
    public var minSWOLF: Double?
    public var strokeDistance: Double?
    public var standingCount: Int?
    public var seatedTime: Double?
    public var standingTime: Double?
    public var maxSeatedPower: Double?
    public var maxStandingPower: Double?
    public var averageSeatedPower: Double?
    public var averageStandingPower: Double?
    public var maxSeatedCadence: Double?
    public var maxStandingCadence: Double?
    public var averageSeatedCadence: Double?
    public var averageStandingCadence: Double?
    public var leftPowerPhaseStart: Double?
    public var leftPowerPhaseEnd: Double?
    public var leftPowerPhaseArcLength: Double?
    public var leftPowerPhaseArcCenter: Double?
    public var leftPowerPhasePeakStart: Double?
    public var leftPowerPhasePeakEnd: Double?
    public var leftPowerPhasePeakArcLength: Double?
    public var leftPowerPhasePeakArcCenter: Double?
    public var leftPlatformCenterOffset: Double?
    public var rightPowerPhaseStart: Double?
    public var rightPowerPhaseEnd: Double?
    public var rightPowerPhaseArcLength: Double?
    public var rightPowerPhaseArcCenter: Double?
    public var rightPowerPhasePeakStart: Double?
    public var rightPowerPhasePeakEnd: Double?
    public var rightPowerPhasePeakArcLength: Double?
    public var rightPowerPhasePeakArcCenter: Double?
    public var rightPlatformCenterOffset: Double?
    public var lactateThresholdHeartRate: Double?
    public var averageGforce: Double?
    public var maxGforce: Double?
    public var verticalRatio: Double?
    public var lactateThresholdSpeed: Double?
    public var directFunctionalThresholdPower: Double?
    public var distancePerStroke: Double?
    public var strokeCadence: Double?
    public var averageStrokeDistance: Double?
    public var averageStrokeCadence: Double?
    public var maxStrokeCadence: Double?
    public var riderPosition: Int?
    public var startTimeGMTDoubleValue: Double?
    public var totalExerciseReps: Int?
    public var totalReps: Int?
    public var totalSets: Int?
    public var activeSets: Int?
    public var maxLapRepCount: Int?
    public var maxDepth: Double?
    public var averageDepth: Double?
    public var surfaceInterval: Double?
    public var startCns: Double?
    public var endCns: Double?
    public var startN2: Double?
    public var endN2: Double?
    public var bottomTime: Double?
    public var maxBottomTime: Double?
    public var diveAlert: String?
    public var endLatitude: Double?
    public var endLongitude: Double?
    public var isDecoDive: Bool?
    public var floorsClimbed: Double?
    public var floorsDescended: Double?
    public var avgVerticalSpeed: Double?
    public var maxVerticalSpeed: Double?
    public var perceivedWorkoutEffort: Int?
    public var flow: Double?
    public var grit: Double?
    public var jumpCount: Int?
    public var caloriesEstimated: Double?
    public var caloriesConsumed: Double?
    public var waterEstimated: Double?
    public var waterConsumed: Double?
    public var minRespirationRate: Double?
    public var maxRespirationRate: Double?
    public var avgRespirationRate: Double?
    public var trainingEffectLabel: String?
    public var activityTrainingLoad: Double?
    public var avgFlow: Double?
    public var avgGrit: Double?
    public var minActivityLapDuration: Double?
    public var startStress: Double?
    public var endStress: Double?
    public var differenceStress: Double?
    public var directWorkoutFeel: Int?
    public var directWorkoutRpe: Int?
    public var directWorkoutComplianceScore: Int?
    public var targetDuration: Double?
    public var targetDistance: Double?
    public var targetAverageSpeed: Double?
    public var moderateIntensityMinutes: Int?
    public var vigorousIntensityMinutes: Int?
    public var steps: Int?
    public var avgStress: Double?
    public var maxStress: Double?
    public var recoveryHeartRate: Int?
    public var beginPotentialStamina: Double?
    public var endPotentialStamina: Double?
    public var minAvailableStamina: Double?
    public var gainSolarActivityTime: Double?
    public var avgSolarChargePercent: Double?
    public var avgEbikeAssistLevelPercent: Double?
    public var avgGradeAdjustedSpeed: Double?
    public var avgWheelchairCadence: Double?
    public var maxWheelchairCadence: Double?
    public var avgJumpRopeCadence: Double?
    public var maxJumpRopeCadence: Double?
    public var avgElapsedDurationVerticalSpeed: Double?
    public var surfaceTypeUnpavedPercentage: Double?
    public var differenceBodyBattery: Int?
    public var beginPackWeight: Double?
    public var impactLoad: Double?
    public var stepSpeedLoss: Double?
    public var stepSpeedLossPercent: Double?
    public var diveCount: Int?
    public var longestPoolApneaInterval: Double?
    public var avgForce: Double?
    public var maxForce: Double?
    public var normalizedForce: Double?
    public var poolApneaBreathHoldDuration: Double?
    public var avgSpo2: Int?
    public var minSpo2: Int?
    public var maxSpo2: Int?
    public var carbonOffset: Double?
    public var packWeightCalories: Int?
    public var messageIndex: Int?
    public var splitType: String?
    public var noOfSplits: Int?
    public var averagePowerTarget: Double?
    public var numFalls: Int?
    public var numClimbSends: Int?
    public var numClimbsAttempted: Int?
    public var numClimbsCompleted: Int?
    public var maxElevationGain: Double?
    public var averageElevationGain: Double?
    public var maxDistance: Int?
    public var maxDistanceWithPrecision: Double?
    public var maxGradeValue: GradeValueDTO?
    public var mode: String?
    public var gamesWon: Int?
    public var swimStraightnessScore: Int?
    public var swimStraightnessExtraDistance: Double?
    public var weightedMeanBestFiveMaxSpeedOverTenSeconds: Double?
    public var maxPisteDifficulty: String?
    public var avgReactionTime: Double?
    public var minReactionTime: Double?
    public var avgStepFrequency: Double?
    public var maxStepFrequency: Double?
    public var gctAirTimeRatio: Double?
    public var maxAcceleration: Double?
    public var avgMaxAcceleration: Double?
    public var avgMaxSpeed: Double?
    public var minStanceTime: Double?
    public var avgStanceTime: Double?
    public var avgStanceTimePercent: Double?
    public var avgStepLength: Double?
    public var maxStepLength: Double?
    public var avgDistanceToMaxSpeed: Double?
    public var avgPackWeight: Int?
    public var maxPackWeight: Int?
    public var maxDuration: Double?
    public var decoDive: Bool?

    public init(
        startTimeLocal: String? = nil,
        startTimeGMT: String? = nil,
        startLatitude: Double? = nil,
        startLongitude: Double? = nil,
        distance: Double? = nil,
        duration: Double? = nil,
        movingDuration: Double? = nil,
        elapsedDuration: Double? = nil,
        elevationGain: Double? = nil,
        elevationLoss: Double? = nil,
        maxElevation: Double? = nil,
        minElevation: Double? = nil,
        avgElevation: Double? = nil,
        averageSpeed: Double? = nil,
        averageMovingSpeed: Double? = nil,
        maxSpeed: Double? = nil,
        calories: Double? = nil,
        bmrCalories: Double? = nil,
        averageHR: Double? = nil,
        maxHR: Double? = nil,
        minHR: Double? = nil,
        averageRunCadence: Double? = nil,
        maxRunCadence: Double? = nil,
        maxLapAvgRunCadence: Double? = nil,
        averageBikeCadence: Double? = nil,
        maxBikeCadence: Double? = nil,
        averageSwimCadence: Double? = nil,
        maxSwimCadence: Double? = nil,
        averageTemperature: Double? = nil,
        maxTemperature: Double? = nil,
        minTemperature: Double? = nil,
        averagePower: Double? = nil,
        maxPower: Double? = nil,
        maxPowerTwentyMinutes: Double? = nil,
        minPower: Double? = nil,
        normalizedPower: Double? = nil,
        functionalThresholdPower: Double? = nil,
        totalWork: Double? = nil,
        leftBalance: Double? = nil,
        rightBalance: Double? = nil,
        leftTorqueEffectiveness: Double? = nil,
        rightTorqueEffectiveness: Double? = nil,
        leftPedalSmoothness: Double? = nil,
        rightPedalSmoothness: Double? = nil,
        groundContactTime: Double? = nil,
        groundContactBalanceLeft: Double? = nil,
        strideLength: Double? = nil,
        verticalOscillation: Double? = nil,
        trainingEffect: Double? = nil,
        anaerobicTrainingEffect: Double? = nil,
        aerobicTrainingEffectMessage: String? = nil,
        anaerobicTrainingEffectMessage: String? = nil,
        trainingStressScore: Double? = nil,
        intensityFactor: Double? = nil,
        poolLength: Double? = nil,
        numberOfActiveLengths: Int? = nil,
        unitOfPoolLength: UnitDTO? = nil,
        totalNumberOfStrokes: Int? = nil,
        averageStrokes: Double? = nil,
        minimumStrokes: Double? = nil,
        averageSWOLF: Double? = nil,
        minSWOLF: Double? = nil,
        strokeDistance: Double? = nil,
        standingCount: Int? = nil,
        seatedTime: Double? = nil,
        standingTime: Double? = nil,
        maxSeatedPower: Double? = nil,
        maxStandingPower: Double? = nil,
        averageSeatedPower: Double? = nil,
        averageStandingPower: Double? = nil,
        maxSeatedCadence: Double? = nil,
        maxStandingCadence: Double? = nil,
        averageSeatedCadence: Double? = nil,
        averageStandingCadence: Double? = nil,
        leftPowerPhaseStart: Double? = nil,
        leftPowerPhaseEnd: Double? = nil,
        leftPowerPhaseArcLength: Double? = nil,
        leftPowerPhaseArcCenter: Double? = nil,
        leftPowerPhasePeakStart: Double? = nil,
        leftPowerPhasePeakEnd: Double? = nil,
        leftPowerPhasePeakArcLength: Double? = nil,
        leftPowerPhasePeakArcCenter: Double? = nil,
        leftPlatformCenterOffset: Double? = nil,
        rightPowerPhaseStart: Double? = nil,
        rightPowerPhaseEnd: Double? = nil,
        rightPowerPhaseArcLength: Double? = nil,
        rightPowerPhaseArcCenter: Double? = nil,
        rightPowerPhasePeakStart: Double? = nil,
        rightPowerPhasePeakEnd: Double? = nil,
        rightPowerPhasePeakArcLength: Double? = nil,
        rightPowerPhasePeakArcCenter: Double? = nil,
        rightPlatformCenterOffset: Double? = nil,
        lactateThresholdHeartRate: Double? = nil,
        averageGforce: Double? = nil,
        maxGforce: Double? = nil,
        verticalRatio: Double? = nil,
        lactateThresholdSpeed: Double? = nil,
        directFunctionalThresholdPower: Double? = nil,
        distancePerStroke: Double? = nil,
        strokeCadence: Double? = nil,
        averageStrokeDistance: Double? = nil,
        averageStrokeCadence: Double? = nil,
        maxStrokeCadence: Double? = nil,
        riderPosition: Int? = nil,
        startTimeGMTDoubleValue: Double? = nil,
        totalExerciseReps: Int? = nil,
        totalReps: Int? = nil,
        totalSets: Int? = nil,
        activeSets: Int? = nil,
        maxLapRepCount: Int? = nil,
        maxDepth: Double? = nil,
        averageDepth: Double? = nil,
        surfaceInterval: Double? = nil,
        startCns: Double? = nil,
        endCns: Double? = nil,
        startN2: Double? = nil,
        endN2: Double? = nil,
        bottomTime: Double? = nil,
        maxBottomTime: Double? = nil,
        diveAlert: String? = nil,
        endLatitude: Double? = nil,
        endLongitude: Double? = nil,
        isDecoDive: Bool? = nil,
        floorsClimbed: Double? = nil,
        floorsDescended: Double? = nil,
        avgVerticalSpeed: Double? = nil,
        maxVerticalSpeed: Double? = nil,
        perceivedWorkoutEffort: Int? = nil,
        flow: Double? = nil,
        grit: Double? = nil,
        jumpCount: Int? = nil,
        caloriesEstimated: Double? = nil,
        caloriesConsumed: Double? = nil,
        waterEstimated: Double? = nil,
        waterConsumed: Double? = nil,
        minRespirationRate: Double? = nil,
        maxRespirationRate: Double? = nil,
        avgRespirationRate: Double? = nil,
        trainingEffectLabel: String? = nil,
        activityTrainingLoad: Double? = nil,
        avgFlow: Double? = nil,
        avgGrit: Double? = nil,
        minActivityLapDuration: Double? = nil,
        startStress: Double? = nil,
        endStress: Double? = nil,
        differenceStress: Double? = nil,
        directWorkoutFeel: Int? = nil,
        directWorkoutRpe: Int? = nil,
        directWorkoutComplianceScore: Int? = nil,
        targetDuration: Double? = nil,
        targetDistance: Double? = nil,
        targetAverageSpeed: Double? = nil,
        moderateIntensityMinutes: Int? = nil,
        vigorousIntensityMinutes: Int? = nil,
        steps: Int? = nil,
        avgStress: Double? = nil,
        maxStress: Double? = nil,
        recoveryHeartRate: Int? = nil,
        beginPotentialStamina: Double? = nil,
        endPotentialStamina: Double? = nil,
        minAvailableStamina: Double? = nil,
        gainSolarActivityTime: Double? = nil,
        avgSolarChargePercent: Double? = nil,
        avgEbikeAssistLevelPercent: Double? = nil,
        avgGradeAdjustedSpeed: Double? = nil,
        avgWheelchairCadence: Double? = nil,
        maxWheelchairCadence: Double? = nil,
        avgJumpRopeCadence: Double? = nil,
        maxJumpRopeCadence: Double? = nil,
        avgElapsedDurationVerticalSpeed: Double? = nil,
        surfaceTypeUnpavedPercentage: Double? = nil,
        differenceBodyBattery: Int? = nil,
        beginPackWeight: Double? = nil,
        impactLoad: Double? = nil,
        stepSpeedLoss: Double? = nil,
        stepSpeedLossPercent: Double? = nil,
        diveCount: Int? = nil,
        longestPoolApneaInterval: Double? = nil,
        avgForce: Double? = nil,
        maxForce: Double? = nil,
        normalizedForce: Double? = nil,
        poolApneaBreathHoldDuration: Double? = nil,
        avgSpo2: Int? = nil,
        minSpo2: Int? = nil,
        maxSpo2: Int? = nil,
        carbonOffset: Double? = nil,
        packWeightCalories: Int? = nil,
        messageIndex: Int? = nil,
        splitType: String? = nil,
        noOfSplits: Int? = nil,
        averagePowerTarget: Double? = nil,
        numFalls: Int? = nil,
        numClimbSends: Int? = nil,
        numClimbsAttempted: Int? = nil,
        numClimbsCompleted: Int? = nil,
        maxElevationGain: Double? = nil,
        averageElevationGain: Double? = nil,
        maxDistance: Int? = nil,
        maxDistanceWithPrecision: Double? = nil,
        maxGradeValue: GradeValueDTO? = nil,
        mode: String? = nil,
        gamesWon: Int? = nil,
        swimStraightnessScore: Int? = nil,
        swimStraightnessExtraDistance: Double? = nil,
        weightedMeanBestFiveMaxSpeedOverTenSeconds: Double? = nil,
        maxPisteDifficulty: String? = nil,
        avgReactionTime: Double? = nil,
        minReactionTime: Double? = nil,
        avgStepFrequency: Double? = nil,
        maxStepFrequency: Double? = nil,
        gctAirTimeRatio: Double? = nil,
        maxAcceleration: Double? = nil,
        avgMaxAcceleration: Double? = nil,
        avgMaxSpeed: Double? = nil,
        minStanceTime: Double? = nil,
        avgStanceTime: Double? = nil,
        avgStanceTimePercent: Double? = nil,
        avgStepLength: Double? = nil,
        maxStepLength: Double? = nil,
        avgDistanceToMaxSpeed: Double? = nil,
        avgPackWeight: Int? = nil,
        maxPackWeight: Int? = nil,
        maxDuration: Double? = nil,
        decoDive: Bool? = nil
    ) {
        self.startTimeLocal = startTimeLocal
        self.startTimeGMT = startTimeGMT
        self.startLatitude = startLatitude
        self.startLongitude = startLongitude
        self.distance = distance
        self.duration = duration
        self.movingDuration = movingDuration
        self.elapsedDuration = elapsedDuration
        self.elevationGain = elevationGain
        self.elevationLoss = elevationLoss
        self.maxElevation = maxElevation
        self.minElevation = minElevation
        self.avgElevation = avgElevation
        self.averageSpeed = averageSpeed
        self.averageMovingSpeed = averageMovingSpeed
        self.maxSpeed = maxSpeed
        self.calories = calories
        self.bmrCalories = bmrCalories
        self.averageHR = averageHR
        self.maxHR = maxHR
        self.minHR = minHR
        self.averageRunCadence = averageRunCadence
        self.maxRunCadence = maxRunCadence
        self.maxLapAvgRunCadence = maxLapAvgRunCadence
        self.averageBikeCadence = averageBikeCadence
        self.maxBikeCadence = maxBikeCadence
        self.averageSwimCadence = averageSwimCadence
        self.maxSwimCadence = maxSwimCadence
        self.averageTemperature = averageTemperature
        self.maxTemperature = maxTemperature
        self.minTemperature = minTemperature
        self.averagePower = averagePower
        self.maxPower = maxPower
        self.maxPowerTwentyMinutes = maxPowerTwentyMinutes
        self.minPower = minPower
        self.normalizedPower = normalizedPower
        self.functionalThresholdPower = functionalThresholdPower
        self.totalWork = totalWork
        self.leftBalance = leftBalance
        self.rightBalance = rightBalance
        self.leftTorqueEffectiveness = leftTorqueEffectiveness
        self.rightTorqueEffectiveness = rightTorqueEffectiveness
        self.leftPedalSmoothness = leftPedalSmoothness
        self.rightPedalSmoothness = rightPedalSmoothness
        self.groundContactTime = groundContactTime
        self.groundContactBalanceLeft = groundContactBalanceLeft
        self.strideLength = strideLength
        self.verticalOscillation = verticalOscillation
        self.trainingEffect = trainingEffect
        self.anaerobicTrainingEffect = anaerobicTrainingEffect
        self.aerobicTrainingEffectMessage = aerobicTrainingEffectMessage
        self.anaerobicTrainingEffectMessage = anaerobicTrainingEffectMessage
        self.trainingStressScore = trainingStressScore
        self.intensityFactor = intensityFactor
        self.poolLength = poolLength
        self.numberOfActiveLengths = numberOfActiveLengths
        self.unitOfPoolLength = unitOfPoolLength
        self.totalNumberOfStrokes = totalNumberOfStrokes
        self.averageStrokes = averageStrokes
        self.minimumStrokes = minimumStrokes
        self.averageSWOLF = averageSWOLF
        self.minSWOLF = minSWOLF
        self.strokeDistance = strokeDistance
        self.standingCount = standingCount
        self.seatedTime = seatedTime
        self.standingTime = standingTime
        self.maxSeatedPower = maxSeatedPower
        self.maxStandingPower = maxStandingPower
        self.averageSeatedPower = averageSeatedPower
        self.averageStandingPower = averageStandingPower
        self.maxSeatedCadence = maxSeatedCadence
        self.maxStandingCadence = maxStandingCadence
        self.averageSeatedCadence = averageSeatedCadence
        self.averageStandingCadence = averageStandingCadence
        self.leftPowerPhaseStart = leftPowerPhaseStart
        self.leftPowerPhaseEnd = leftPowerPhaseEnd
        self.leftPowerPhaseArcLength = leftPowerPhaseArcLength
        self.leftPowerPhaseArcCenter = leftPowerPhaseArcCenter
        self.leftPowerPhasePeakStart = leftPowerPhasePeakStart
        self.leftPowerPhasePeakEnd = leftPowerPhasePeakEnd
        self.leftPowerPhasePeakArcLength = leftPowerPhasePeakArcLength
        self.leftPowerPhasePeakArcCenter = leftPowerPhasePeakArcCenter
        self.leftPlatformCenterOffset = leftPlatformCenterOffset
        self.rightPowerPhaseStart = rightPowerPhaseStart
        self.rightPowerPhaseEnd = rightPowerPhaseEnd
        self.rightPowerPhaseArcLength = rightPowerPhaseArcLength
        self.rightPowerPhaseArcCenter = rightPowerPhaseArcCenter
        self.rightPowerPhasePeakStart = rightPowerPhasePeakStart
        self.rightPowerPhasePeakEnd = rightPowerPhasePeakEnd
        self.rightPowerPhasePeakArcLength = rightPowerPhasePeakArcLength
        self.rightPowerPhasePeakArcCenter = rightPowerPhasePeakArcCenter
        self.rightPlatformCenterOffset = rightPlatformCenterOffset
        self.lactateThresholdHeartRate = lactateThresholdHeartRate
        self.averageGforce = averageGforce
        self.maxGforce = maxGforce
        self.verticalRatio = verticalRatio
        self.lactateThresholdSpeed = lactateThresholdSpeed
        self.directFunctionalThresholdPower = directFunctionalThresholdPower
        self.distancePerStroke = distancePerStroke
        self.strokeCadence = strokeCadence
        self.averageStrokeDistance = averageStrokeDistance
        self.averageStrokeCadence = averageStrokeCadence
        self.maxStrokeCadence = maxStrokeCadence
        self.riderPosition = riderPosition
        self.startTimeGMTDoubleValue = startTimeGMTDoubleValue
        self.totalExerciseReps = totalExerciseReps
        self.totalReps = totalReps
        self.totalSets = totalSets
        self.activeSets = activeSets
        self.maxLapRepCount = maxLapRepCount
        self.maxDepth = maxDepth
        self.averageDepth = averageDepth
        self.surfaceInterval = surfaceInterval
        self.startCns = startCns
        self.endCns = endCns
        self.startN2 = startN2
        self.endN2 = endN2
        self.bottomTime = bottomTime
        self.maxBottomTime = maxBottomTime
        self.diveAlert = diveAlert
        self.endLatitude = endLatitude
        self.endLongitude = endLongitude
        self.isDecoDive = isDecoDive
        self.floorsClimbed = floorsClimbed
        self.floorsDescended = floorsDescended
        self.avgVerticalSpeed = avgVerticalSpeed
        self.maxVerticalSpeed = maxVerticalSpeed
        self.perceivedWorkoutEffort = perceivedWorkoutEffort
        self.flow = flow
        self.grit = grit
        self.jumpCount = jumpCount
        self.caloriesEstimated = caloriesEstimated
        self.caloriesConsumed = caloriesConsumed
        self.waterEstimated = waterEstimated
        self.waterConsumed = waterConsumed
        self.minRespirationRate = minRespirationRate
        self.maxRespirationRate = maxRespirationRate
        self.avgRespirationRate = avgRespirationRate
        self.trainingEffectLabel = trainingEffectLabel
        self.activityTrainingLoad = activityTrainingLoad
        self.avgFlow = avgFlow
        self.avgGrit = avgGrit
        self.minActivityLapDuration = minActivityLapDuration
        self.startStress = startStress
        self.endStress = endStress
        self.differenceStress = differenceStress
        self.directWorkoutFeel = directWorkoutFeel
        self.directWorkoutRpe = directWorkoutRpe
        self.directWorkoutComplianceScore = directWorkoutComplianceScore
        self.targetDuration = targetDuration
        self.targetDistance = targetDistance
        self.targetAverageSpeed = targetAverageSpeed
        self.moderateIntensityMinutes = moderateIntensityMinutes
        self.vigorousIntensityMinutes = vigorousIntensityMinutes
        self.steps = steps
        self.avgStress = avgStress
        self.maxStress = maxStress
        self.recoveryHeartRate = recoveryHeartRate
        self.beginPotentialStamina = beginPotentialStamina
        self.endPotentialStamina = endPotentialStamina
        self.minAvailableStamina = minAvailableStamina
        self.gainSolarActivityTime = gainSolarActivityTime
        self.avgSolarChargePercent = avgSolarChargePercent
        self.avgEbikeAssistLevelPercent = avgEbikeAssistLevelPercent
        self.avgGradeAdjustedSpeed = avgGradeAdjustedSpeed
        self.avgWheelchairCadence = avgWheelchairCadence
        self.maxWheelchairCadence = maxWheelchairCadence
        self.avgJumpRopeCadence = avgJumpRopeCadence
        self.maxJumpRopeCadence = maxJumpRopeCadence
        self.avgElapsedDurationVerticalSpeed = avgElapsedDurationVerticalSpeed
        self.surfaceTypeUnpavedPercentage = surfaceTypeUnpavedPercentage
        self.differenceBodyBattery = differenceBodyBattery
        self.beginPackWeight = beginPackWeight
        self.impactLoad = impactLoad
        self.stepSpeedLoss = stepSpeedLoss
        self.stepSpeedLossPercent = stepSpeedLossPercent
        self.diveCount = diveCount
        self.longestPoolApneaInterval = longestPoolApneaInterval
        self.avgForce = avgForce
        self.maxForce = maxForce
        self.normalizedForce = normalizedForce
        self.poolApneaBreathHoldDuration = poolApneaBreathHoldDuration
        self.avgSpo2 = avgSpo2
        self.minSpo2 = minSpo2
        self.maxSpo2 = maxSpo2
        self.carbonOffset = carbonOffset
        self.packWeightCalories = packWeightCalories
        self.messageIndex = messageIndex
        self.splitType = splitType
        self.noOfSplits = noOfSplits
        self.averagePowerTarget = averagePowerTarget
        self.numFalls = numFalls
        self.numClimbSends = numClimbSends
        self.numClimbsAttempted = numClimbsAttempted
        self.numClimbsCompleted = numClimbsCompleted
        self.maxElevationGain = maxElevationGain
        self.averageElevationGain = averageElevationGain
        self.maxDistance = maxDistance
        self.maxDistanceWithPrecision = maxDistanceWithPrecision
        self.maxGradeValue = maxGradeValue
        self.mode = mode
        self.gamesWon = gamesWon
        self.swimStraightnessScore = swimStraightnessScore
        self.swimStraightnessExtraDistance = swimStraightnessExtraDistance
        self.weightedMeanBestFiveMaxSpeedOverTenSeconds = weightedMeanBestFiveMaxSpeedOverTenSeconds
        self.maxPisteDifficulty = maxPisteDifficulty
        self.avgReactionTime = avgReactionTime
        self.minReactionTime = minReactionTime
        self.avgStepFrequency = avgStepFrequency
        self.maxStepFrequency = maxStepFrequency
        self.gctAirTimeRatio = gctAirTimeRatio
        self.maxAcceleration = maxAcceleration
        self.avgMaxAcceleration = avgMaxAcceleration
        self.avgMaxSpeed = avgMaxSpeed
        self.minStanceTime = minStanceTime
        self.avgStanceTime = avgStanceTime
        self.avgStanceTimePercent = avgStanceTimePercent
        self.avgStepLength = avgStepLength
        self.maxStepLength = maxStepLength
        self.avgDistanceToMaxSpeed = avgDistanceToMaxSpeed
        self.avgPackWeight = avgPackWeight
        self.maxPackWeight = maxPackWeight
        self.maxDuration = maxDuration
        self.decoDive = decoDive
    }

    enum CodingKeys: String, CodingKey {
        case startTimeLocal
        case startTimeGMT
        case startLatitude
        case startLongitude
        case distance
        case duration
        case movingDuration
        case elapsedDuration
        case elevationGain
        case elevationLoss
        case maxElevation
        case minElevation
        case avgElevation
        case averageSpeed
        case averageMovingSpeed
        case maxSpeed
        case calories
        case bmrCalories
        case averageHR
        case maxHR
        case minHR
        case averageRunCadence
        case maxRunCadence
        case maxLapAvgRunCadence
        case averageBikeCadence
        case maxBikeCadence
        case averageSwimCadence
        case maxSwimCadence
        case averageTemperature
        case maxTemperature
        case minTemperature
        case averagePower
        case maxPower
        case maxPowerTwentyMinutes
        case minPower
        case normalizedPower
        case functionalThresholdPower
        case totalWork
        case leftBalance
        case rightBalance
        case leftTorqueEffectiveness
        case rightTorqueEffectiveness
        case leftPedalSmoothness
        case rightPedalSmoothness
        case groundContactTime
        case groundContactBalanceLeft
        case strideLength
        case verticalOscillation
        case trainingEffect
        case anaerobicTrainingEffect
        case aerobicTrainingEffectMessage
        case anaerobicTrainingEffectMessage
        case trainingStressScore
        case intensityFactor
        case poolLength
        case numberOfActiveLengths
        case unitOfPoolLength
        case totalNumberOfStrokes
        case averageStrokes
        case minimumStrokes
        case averageSWOLF
        case minSWOLF
        case strokeDistance
        case standingCount
        case seatedTime
        case standingTime
        case maxSeatedPower
        case maxStandingPower
        case averageSeatedPower
        case averageStandingPower
        case maxSeatedCadence
        case maxStandingCadence
        case averageSeatedCadence
        case averageStandingCadence
        case leftPowerPhaseStart
        case leftPowerPhaseEnd
        case leftPowerPhaseArcLength
        case leftPowerPhaseArcCenter
        case leftPowerPhasePeakStart
        case leftPowerPhasePeakEnd
        case leftPowerPhasePeakArcLength
        case leftPowerPhasePeakArcCenter
        case leftPlatformCenterOffset
        case rightPowerPhaseStart
        case rightPowerPhaseEnd
        case rightPowerPhaseArcLength
        case rightPowerPhaseArcCenter
        case rightPowerPhasePeakStart
        case rightPowerPhasePeakEnd
        case rightPowerPhasePeakArcLength
        case rightPowerPhasePeakArcCenter
        case rightPlatformCenterOffset
        case lactateThresholdHeartRate
        case averageGforce
        case maxGforce
        case verticalRatio
        case lactateThresholdSpeed
        case directFunctionalThresholdPower
        case distancePerStroke
        case strokeCadence
        case averageStrokeDistance
        case averageStrokeCadence
        case maxStrokeCadence
        case riderPosition
        case startTimeGMTDoubleValue
        case totalExerciseReps
        case totalReps
        case totalSets
        case activeSets
        case maxLapRepCount
        case maxDepth
        case averageDepth
        case surfaceInterval
        case startCns
        case endCns
        case startN2
        case endN2
        case bottomTime
        case maxBottomTime
        case diveAlert
        case endLatitude
        case endLongitude
        case isDecoDive
        case floorsClimbed
        case floorsDescended
        case avgVerticalSpeed
        case maxVerticalSpeed
        case perceivedWorkoutEffort
        case flow
        case grit
        case jumpCount
        case caloriesEstimated
        case caloriesConsumed
        case waterEstimated
        case waterConsumed
        case minRespirationRate
        case maxRespirationRate
        case avgRespirationRate
        case trainingEffectLabel
        case activityTrainingLoad
        case avgFlow
        case avgGrit
        case minActivityLapDuration
        case startStress
        case endStress
        case differenceStress
        case directWorkoutFeel
        case directWorkoutRpe
        case directWorkoutComplianceScore
        case targetDuration
        case targetDistance
        case targetAverageSpeed
        case moderateIntensityMinutes
        case vigorousIntensityMinutes
        case steps
        case avgStress
        case maxStress
        case recoveryHeartRate
        case beginPotentialStamina
        case endPotentialStamina
        case minAvailableStamina
        case gainSolarActivityTime
        case avgSolarChargePercent
        case avgEbikeAssistLevelPercent
        case avgGradeAdjustedSpeed
        case avgWheelchairCadence
        case maxWheelchairCadence
        case avgJumpRopeCadence
        case maxJumpRopeCadence
        case avgElapsedDurationVerticalSpeed
        case surfaceTypeUnpavedPercentage
        case differenceBodyBattery
        case beginPackWeight
        case impactLoad
        case stepSpeedLoss
        case stepSpeedLossPercent
        case diveCount
        case longestPoolApneaInterval
        case avgForce
        case maxForce
        case normalizedForce
        case poolApneaBreathHoldDuration
        case avgSpo2
        case minSpo2
        case maxSpo2
        case carbonOffset
        case packWeightCalories
        case messageIndex
        case splitType
        case noOfSplits
        case averagePowerTarget
        case numFalls
        case numClimbSends
        case numClimbsAttempted
        case numClimbsCompleted
        case maxElevationGain
        case averageElevationGain
        case maxDistance
        case maxDistanceWithPrecision
        case maxGradeValue
        case mode
        case gamesWon
        case swimStraightnessScore
        case swimStraightnessExtraDistance
        case weightedMeanBestFiveMaxSpeedOverTenSeconds
        case maxPisteDifficulty
        case avgReactionTime
        case minReactionTime
        case avgStepFrequency
        case maxStepFrequency
        case gctAirTimeRatio
        case maxAcceleration
        case avgMaxAcceleration
        case avgMaxSpeed
        case minStanceTime
        case avgStanceTime
        case avgStanceTimePercent
        case avgStepLength
        case maxStepLength
        case avgDistanceToMaxSpeed
        case avgPackWeight
        case maxPackWeight
        case maxDuration
        case decoDive
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.startTimeLocal = container.lenient(String.self, forKey: .startTimeLocal)
        self.startTimeGMT = container.lenient(String.self, forKey: .startTimeGMT)
        self.startLatitude = container.lenient(Double.self, forKey: .startLatitude)
        self.startLongitude = container.lenient(Double.self, forKey: .startLongitude)
        self.distance = container.lenient(Double.self, forKey: .distance)
        self.duration = container.lenient(Double.self, forKey: .duration)
        self.movingDuration = container.lenient(Double.self, forKey: .movingDuration)
        self.elapsedDuration = container.lenient(Double.self, forKey: .elapsedDuration)
        self.elevationGain = container.lenient(Double.self, forKey: .elevationGain)
        self.elevationLoss = container.lenient(Double.self, forKey: .elevationLoss)
        self.maxElevation = container.lenient(Double.self, forKey: .maxElevation)
        self.minElevation = container.lenient(Double.self, forKey: .minElevation)
        self.avgElevation = container.lenient(Double.self, forKey: .avgElevation)
        self.averageSpeed = container.lenient(Double.self, forKey: .averageSpeed)
        self.averageMovingSpeed = container.lenient(Double.self, forKey: .averageMovingSpeed)
        self.maxSpeed = container.lenient(Double.self, forKey: .maxSpeed)
        self.calories = container.lenient(Double.self, forKey: .calories)
        self.bmrCalories = container.lenient(Double.self, forKey: .bmrCalories)
        self.averageHR = container.lenient(Double.self, forKey: .averageHR)
        self.maxHR = container.lenient(Double.self, forKey: .maxHR)
        self.minHR = container.lenient(Double.self, forKey: .minHR)
        self.averageRunCadence = container.lenient(Double.self, forKey: .averageRunCadence)
        self.maxRunCadence = container.lenient(Double.self, forKey: .maxRunCadence)
        self.maxLapAvgRunCadence = container.lenient(Double.self, forKey: .maxLapAvgRunCadence)
        self.averageBikeCadence = container.lenient(Double.self, forKey: .averageBikeCadence)
        self.maxBikeCadence = container.lenient(Double.self, forKey: .maxBikeCadence)
        self.averageSwimCadence = container.lenient(Double.self, forKey: .averageSwimCadence)
        self.maxSwimCadence = container.lenient(Double.self, forKey: .maxSwimCadence)
        self.averageTemperature = container.lenient(Double.self, forKey: .averageTemperature)
        self.maxTemperature = container.lenient(Double.self, forKey: .maxTemperature)
        self.minTemperature = container.lenient(Double.self, forKey: .minTemperature)
        self.averagePower = container.lenient(Double.self, forKey: .averagePower)
        self.maxPower = container.lenient(Double.self, forKey: .maxPower)
        self.maxPowerTwentyMinutes = container.lenient(Double.self, forKey: .maxPowerTwentyMinutes)
        self.minPower = container.lenient(Double.self, forKey: .minPower)
        self.normalizedPower = container.lenient(Double.self, forKey: .normalizedPower)
        self.functionalThresholdPower = container.lenient(Double.self, forKey: .functionalThresholdPower)
        self.totalWork = container.lenient(Double.self, forKey: .totalWork)
        self.leftBalance = container.lenient(Double.self, forKey: .leftBalance)
        self.rightBalance = container.lenient(Double.self, forKey: .rightBalance)
        self.leftTorqueEffectiveness = container.lenient(Double.self, forKey: .leftTorqueEffectiveness)
        self.rightTorqueEffectiveness = container.lenient(Double.self, forKey: .rightTorqueEffectiveness)
        self.leftPedalSmoothness = container.lenient(Double.self, forKey: .leftPedalSmoothness)
        self.rightPedalSmoothness = container.lenient(Double.self, forKey: .rightPedalSmoothness)
        self.groundContactTime = container.lenient(Double.self, forKey: .groundContactTime)
        self.groundContactBalanceLeft = container.lenient(Double.self, forKey: .groundContactBalanceLeft)
        self.strideLength = container.lenient(Double.self, forKey: .strideLength)
        self.verticalOscillation = container.lenient(Double.self, forKey: .verticalOscillation)
        self.trainingEffect = container.lenient(Double.self, forKey: .trainingEffect)
        self.anaerobicTrainingEffect = container.lenient(Double.self, forKey: .anaerobicTrainingEffect)
        self.aerobicTrainingEffectMessage = container.lenient(String.self, forKey: .aerobicTrainingEffectMessage)
        self.anaerobicTrainingEffectMessage = container.lenient(String.self, forKey: .anaerobicTrainingEffectMessage)
        self.trainingStressScore = container.lenient(Double.self, forKey: .trainingStressScore)
        self.intensityFactor = container.lenient(Double.self, forKey: .intensityFactor)
        self.poolLength = container.lenient(Double.self, forKey: .poolLength)
        self.numberOfActiveLengths = container.lenient(Int.self, forKey: .numberOfActiveLengths)
        self.unitOfPoolLength = container.lenient(UnitDTO.self, forKey: .unitOfPoolLength)
        self.totalNumberOfStrokes = container.lenient(Int.self, forKey: .totalNumberOfStrokes)
        self.averageStrokes = container.lenient(Double.self, forKey: .averageStrokes)
        self.minimumStrokes = container.lenient(Double.self, forKey: .minimumStrokes)
        self.averageSWOLF = container.lenient(Double.self, forKey: .averageSWOLF)
        self.minSWOLF = container.lenient(Double.self, forKey: .minSWOLF)
        self.strokeDistance = container.lenient(Double.self, forKey: .strokeDistance)
        self.standingCount = container.lenient(Int.self, forKey: .standingCount)
        self.seatedTime = container.lenient(Double.self, forKey: .seatedTime)
        self.standingTime = container.lenient(Double.self, forKey: .standingTime)
        self.maxSeatedPower = container.lenient(Double.self, forKey: .maxSeatedPower)
        self.maxStandingPower = container.lenient(Double.self, forKey: .maxStandingPower)
        self.averageSeatedPower = container.lenient(Double.self, forKey: .averageSeatedPower)
        self.averageStandingPower = container.lenient(Double.self, forKey: .averageStandingPower)
        self.maxSeatedCadence = container.lenient(Double.self, forKey: .maxSeatedCadence)
        self.maxStandingCadence = container.lenient(Double.self, forKey: .maxStandingCadence)
        self.averageSeatedCadence = container.lenient(Double.self, forKey: .averageSeatedCadence)
        self.averageStandingCadence = container.lenient(Double.self, forKey: .averageStandingCadence)
        self.leftPowerPhaseStart = container.lenient(Double.self, forKey: .leftPowerPhaseStart)
        self.leftPowerPhaseEnd = container.lenient(Double.self, forKey: .leftPowerPhaseEnd)
        self.leftPowerPhaseArcLength = container.lenient(Double.self, forKey: .leftPowerPhaseArcLength)
        self.leftPowerPhaseArcCenter = container.lenient(Double.self, forKey: .leftPowerPhaseArcCenter)
        self.leftPowerPhasePeakStart = container.lenient(Double.self, forKey: .leftPowerPhasePeakStart)
        self.leftPowerPhasePeakEnd = container.lenient(Double.self, forKey: .leftPowerPhasePeakEnd)
        self.leftPowerPhasePeakArcLength = container.lenient(Double.self, forKey: .leftPowerPhasePeakArcLength)
        self.leftPowerPhasePeakArcCenter = container.lenient(Double.self, forKey: .leftPowerPhasePeakArcCenter)
        self.leftPlatformCenterOffset = container.lenient(Double.self, forKey: .leftPlatformCenterOffset)
        self.rightPowerPhaseStart = container.lenient(Double.self, forKey: .rightPowerPhaseStart)
        self.rightPowerPhaseEnd = container.lenient(Double.self, forKey: .rightPowerPhaseEnd)
        self.rightPowerPhaseArcLength = container.lenient(Double.self, forKey: .rightPowerPhaseArcLength)
        self.rightPowerPhaseArcCenter = container.lenient(Double.self, forKey: .rightPowerPhaseArcCenter)
        self.rightPowerPhasePeakStart = container.lenient(Double.self, forKey: .rightPowerPhasePeakStart)
        self.rightPowerPhasePeakEnd = container.lenient(Double.self, forKey: .rightPowerPhasePeakEnd)
        self.rightPowerPhasePeakArcLength = container.lenient(Double.self, forKey: .rightPowerPhasePeakArcLength)
        self.rightPowerPhasePeakArcCenter = container.lenient(Double.self, forKey: .rightPowerPhasePeakArcCenter)
        self.rightPlatformCenterOffset = container.lenient(Double.self, forKey: .rightPlatformCenterOffset)
        self.lactateThresholdHeartRate = container.lenient(Double.self, forKey: .lactateThresholdHeartRate)
        self.averageGforce = container.lenient(Double.self, forKey: .averageGforce)
        self.maxGforce = container.lenient(Double.self, forKey: .maxGforce)
        self.verticalRatio = container.lenient(Double.self, forKey: .verticalRatio)
        self.lactateThresholdSpeed = container.lenient(Double.self, forKey: .lactateThresholdSpeed)
        self.directFunctionalThresholdPower = container.lenient(Double.self, forKey: .directFunctionalThresholdPower)
        self.distancePerStroke = container.lenient(Double.self, forKey: .distancePerStroke)
        self.strokeCadence = container.lenient(Double.self, forKey: .strokeCadence)
        self.averageStrokeDistance = container.lenient(Double.self, forKey: .averageStrokeDistance)
        self.averageStrokeCadence = container.lenient(Double.self, forKey: .averageStrokeCadence)
        self.maxStrokeCadence = container.lenient(Double.self, forKey: .maxStrokeCadence)
        self.riderPosition = container.lenient(Int.self, forKey: .riderPosition)
        self.startTimeGMTDoubleValue = container.lenient(Double.self, forKey: .startTimeGMTDoubleValue)
        self.totalExerciseReps = container.lenient(Int.self, forKey: .totalExerciseReps)
        self.totalReps = container.lenient(Int.self, forKey: .totalReps)
        self.totalSets = container.lenient(Int.self, forKey: .totalSets)
        self.activeSets = container.lenient(Int.self, forKey: .activeSets)
        self.maxLapRepCount = container.lenient(Int.self, forKey: .maxLapRepCount)
        self.maxDepth = container.lenient(Double.self, forKey: .maxDepth)
        self.averageDepth = container.lenient(Double.self, forKey: .averageDepth)
        self.surfaceInterval = container.lenient(Double.self, forKey: .surfaceInterval)
        self.startCns = container.lenient(Double.self, forKey: .startCns)
        self.endCns = container.lenient(Double.self, forKey: .endCns)
        self.startN2 = container.lenient(Double.self, forKey: .startN2)
        self.endN2 = container.lenient(Double.self, forKey: .endN2)
        self.bottomTime = container.lenient(Double.self, forKey: .bottomTime)
        self.maxBottomTime = container.lenient(Double.self, forKey: .maxBottomTime)
        self.diveAlert = container.lenient(String.self, forKey: .diveAlert)
        self.endLatitude = container.lenient(Double.self, forKey: .endLatitude)
        self.endLongitude = container.lenient(Double.self, forKey: .endLongitude)
        self.isDecoDive = container.lenient(Bool.self, forKey: .isDecoDive)
        self.floorsClimbed = container.lenient(Double.self, forKey: .floorsClimbed)
        self.floorsDescended = container.lenient(Double.self, forKey: .floorsDescended)
        self.avgVerticalSpeed = container.lenient(Double.self, forKey: .avgVerticalSpeed)
        self.maxVerticalSpeed = container.lenient(Double.self, forKey: .maxVerticalSpeed)
        self.perceivedWorkoutEffort = container.lenient(Int.self, forKey: .perceivedWorkoutEffort)
        self.flow = container.lenient(Double.self, forKey: .flow)
        self.grit = container.lenient(Double.self, forKey: .grit)
        self.jumpCount = container.lenient(Int.self, forKey: .jumpCount)
        self.caloriesEstimated = container.lenient(Double.self, forKey: .caloriesEstimated)
        self.caloriesConsumed = container.lenient(Double.self, forKey: .caloriesConsumed)
        self.waterEstimated = container.lenient(Double.self, forKey: .waterEstimated)
        self.waterConsumed = container.lenient(Double.self, forKey: .waterConsumed)
        self.minRespirationRate = container.lenient(Double.self, forKey: .minRespirationRate)
        self.maxRespirationRate = container.lenient(Double.self, forKey: .maxRespirationRate)
        self.avgRespirationRate = container.lenient(Double.self, forKey: .avgRespirationRate)
        self.trainingEffectLabel = container.lenient(String.self, forKey: .trainingEffectLabel)
        self.activityTrainingLoad = container.lenient(Double.self, forKey: .activityTrainingLoad)
        self.avgFlow = container.lenient(Double.self, forKey: .avgFlow)
        self.avgGrit = container.lenient(Double.self, forKey: .avgGrit)
        self.minActivityLapDuration = container.lenient(Double.self, forKey: .minActivityLapDuration)
        self.startStress = container.lenient(Double.self, forKey: .startStress)
        self.endStress = container.lenient(Double.self, forKey: .endStress)
        self.differenceStress = container.lenient(Double.self, forKey: .differenceStress)
        self.directWorkoutFeel = container.lenient(Int.self, forKey: .directWorkoutFeel)
        self.directWorkoutRpe = container.lenient(Int.self, forKey: .directWorkoutRpe)
        self.directWorkoutComplianceScore = container.lenient(Int.self, forKey: .directWorkoutComplianceScore)
        self.targetDuration = container.lenient(Double.self, forKey: .targetDuration)
        self.targetDistance = container.lenient(Double.self, forKey: .targetDistance)
        self.targetAverageSpeed = container.lenient(Double.self, forKey: .targetAverageSpeed)
        self.moderateIntensityMinutes = container.lenient(Int.self, forKey: .moderateIntensityMinutes)
        self.vigorousIntensityMinutes = container.lenient(Int.self, forKey: .vigorousIntensityMinutes)
        self.steps = container.lenient(Int.self, forKey: .steps)
        self.avgStress = container.lenient(Double.self, forKey: .avgStress)
        self.maxStress = container.lenient(Double.self, forKey: .maxStress)
        self.recoveryHeartRate = container.lenient(Int.self, forKey: .recoveryHeartRate)
        self.beginPotentialStamina = container.lenient(Double.self, forKey: .beginPotentialStamina)
        self.endPotentialStamina = container.lenient(Double.self, forKey: .endPotentialStamina)
        self.minAvailableStamina = container.lenient(Double.self, forKey: .minAvailableStamina)
        self.gainSolarActivityTime = container.lenient(Double.self, forKey: .gainSolarActivityTime)
        self.avgSolarChargePercent = container.lenient(Double.self, forKey: .avgSolarChargePercent)
        self.avgEbikeAssistLevelPercent = container.lenient(Double.self, forKey: .avgEbikeAssistLevelPercent)
        self.avgGradeAdjustedSpeed = container.lenient(Double.self, forKey: .avgGradeAdjustedSpeed)
        self.avgWheelchairCadence = container.lenient(Double.self, forKey: .avgWheelchairCadence)
        self.maxWheelchairCadence = container.lenient(Double.self, forKey: .maxWheelchairCadence)
        self.avgJumpRopeCadence = container.lenient(Double.self, forKey: .avgJumpRopeCadence)
        self.maxJumpRopeCadence = container.lenient(Double.self, forKey: .maxJumpRopeCadence)
        self.avgElapsedDurationVerticalSpeed = container.lenient(Double.self, forKey: .avgElapsedDurationVerticalSpeed)
        self.surfaceTypeUnpavedPercentage = container.lenient(Double.self, forKey: .surfaceTypeUnpavedPercentage)
        self.differenceBodyBattery = container.lenient(Int.self, forKey: .differenceBodyBattery)
        self.beginPackWeight = container.lenient(Double.self, forKey: .beginPackWeight)
        self.impactLoad = container.lenient(Double.self, forKey: .impactLoad)
        self.stepSpeedLoss = container.lenient(Double.self, forKey: .stepSpeedLoss)
        self.stepSpeedLossPercent = container.lenient(Double.self, forKey: .stepSpeedLossPercent)
        self.diveCount = container.lenient(Int.self, forKey: .diveCount)
        self.longestPoolApneaInterval = container.lenient(Double.self, forKey: .longestPoolApneaInterval)
        self.avgForce = container.lenient(Double.self, forKey: .avgForce)
        self.maxForce = container.lenient(Double.self, forKey: .maxForce)
        self.normalizedForce = container.lenient(Double.self, forKey: .normalizedForce)
        self.poolApneaBreathHoldDuration = container.lenient(Double.self, forKey: .poolApneaBreathHoldDuration)
        self.avgSpo2 = container.lenient(Int.self, forKey: .avgSpo2)
        self.minSpo2 = container.lenient(Int.self, forKey: .minSpo2)
        self.maxSpo2 = container.lenient(Int.self, forKey: .maxSpo2)
        self.carbonOffset = container.lenient(Double.self, forKey: .carbonOffset)
        self.packWeightCalories = container.lenient(Int.self, forKey: .packWeightCalories)
        self.messageIndex = container.lenient(Int.self, forKey: .messageIndex)
        self.splitType = container.lenient(String.self, forKey: .splitType)
        self.noOfSplits = container.lenient(Int.self, forKey: .noOfSplits)
        self.averagePowerTarget = container.lenient(Double.self, forKey: .averagePowerTarget)
        self.numFalls = container.lenient(Int.self, forKey: .numFalls)
        self.numClimbSends = container.lenient(Int.self, forKey: .numClimbSends)
        self.numClimbsAttempted = container.lenient(Int.self, forKey: .numClimbsAttempted)
        self.numClimbsCompleted = container.lenient(Int.self, forKey: .numClimbsCompleted)
        self.maxElevationGain = container.lenient(Double.self, forKey: .maxElevationGain)
        self.averageElevationGain = container.lenient(Double.self, forKey: .averageElevationGain)
        self.maxDistance = container.lenient(Int.self, forKey: .maxDistance)
        self.maxDistanceWithPrecision = container.lenient(Double.self, forKey: .maxDistanceWithPrecision)
        self.maxGradeValue = container.lenient(GradeValueDTO.self, forKey: .maxGradeValue)
        self.mode = container.lenient(String.self, forKey: .mode)
        self.gamesWon = container.lenient(Int.self, forKey: .gamesWon)
        self.swimStraightnessScore = container.lenient(Int.self, forKey: .swimStraightnessScore)
        self.swimStraightnessExtraDistance = container.lenient(Double.self, forKey: .swimStraightnessExtraDistance)
        self.weightedMeanBestFiveMaxSpeedOverTenSeconds = container.lenient(Double.self, forKey: .weightedMeanBestFiveMaxSpeedOverTenSeconds)
        self.maxPisteDifficulty = container.lenient(String.self, forKey: .maxPisteDifficulty)
        self.avgReactionTime = container.lenient(Double.self, forKey: .avgReactionTime)
        self.minReactionTime = container.lenient(Double.self, forKey: .minReactionTime)
        self.avgStepFrequency = container.lenient(Double.self, forKey: .avgStepFrequency)
        self.maxStepFrequency = container.lenient(Double.self, forKey: .maxStepFrequency)
        self.gctAirTimeRatio = container.lenient(Double.self, forKey: .gctAirTimeRatio)
        self.maxAcceleration = container.lenient(Double.self, forKey: .maxAcceleration)
        self.avgMaxAcceleration = container.lenient(Double.self, forKey: .avgMaxAcceleration)
        self.avgMaxSpeed = container.lenient(Double.self, forKey: .avgMaxSpeed)
        self.minStanceTime = container.lenient(Double.self, forKey: .minStanceTime)
        self.avgStanceTime = container.lenient(Double.self, forKey: .avgStanceTime)
        self.avgStanceTimePercent = container.lenient(Double.self, forKey: .avgStanceTimePercent)
        self.avgStepLength = container.lenient(Double.self, forKey: .avgStepLength)
        self.maxStepLength = container.lenient(Double.self, forKey: .maxStepLength)
        self.avgDistanceToMaxSpeed = container.lenient(Double.self, forKey: .avgDistanceToMaxSpeed)
        self.avgPackWeight = container.lenient(Int.self, forKey: .avgPackWeight)
        self.maxPackWeight = container.lenient(Int.self, forKey: .maxPackWeight)
        self.maxDuration = container.lenient(Double.self, forKey: .maxDuration)
        self.decoDive = container.lenient(Bool.self, forKey: .decoDive)
    }
}
