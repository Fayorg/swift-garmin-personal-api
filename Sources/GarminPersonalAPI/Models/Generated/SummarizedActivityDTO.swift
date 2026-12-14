import Foundation

public struct SummarizedActivityDTO: Codable, Sendable, Hashable {
    public var activityId: Int?
    public var activityName: String?
    public var description: String?
    public var startTimeLocal: String?
    public var startTimeGMT: String?
    public var activityType: ActivityTypeDTO?
    public var eventType: EventTypeDTO?
    public var comments: [ActivityCommentDTO]?
    public var isFavorite: Bool?
    public var isPR: Bool?
    public var isAutoCalcCalories: Bool?
    public var isParent: Bool?
    public var parentId: Int?
    public var distance: Double?
    public var duration: Double?
    public var elapsedDuration: Double?
    public var movingDuration: Double?
    public var elevationGain: Double?
    public var elevationLoss: Double?
    public var averageSpeed: Double?
    public var maxSpeed: Double?
    public var startLatitude: Double?
    public var startLongitude: Double?
    public var hasPolyline: Bool?
    public var hasImages: Bool?
    public var ownerId: Int?
    public var ownerDisplayName: String?
    public var ownerFullName: String?
    public var ownerProfileImageUrlSmall: String?
    public var ownerProfileImageUrlMedium: String?
    public var ownerProfileImageUrlLarge: String?
    public var calories: Double?
    public var bmrCalories: Double?
    public var averageHR: Double?
    public var maxHR: Double?
    public var averageRunningCadenceInStepsPerMinute: Double?
    public var maxRunningCadenceInStepsPerMinute: Double?
    public var maxLapAvgRunCadence: Double?
    public var averageBikingCadenceInRevPerMinute: Double?
    public var maxBikingCadenceInRevPerMinute: Double?
    public var averageSwimCadenceInStrokesPerMinute: Double?
    public var maxSwimCadenceInStrokesPerMinute: Double?
    public var averageSwolf: Double?
    public var activeLengths: Int?
    public var steps: Int?
    public var numberOfActivityLikes: Int?
    public var numberOfActivityComments: Int?
    public var likedByUser: Bool?
    public var commentedByUser: Bool?
    public var activityLikeDisplayNames: [String]?
    public var activityLikeFullNames: [String]?
    public var activityLikeProfileImageUrls: [String]?
    public var requestorRelationship: String?
    public var privacy: AccessControlRuleDTO?
    public var poolLength: Double?
    public var unitOfPoolLength: UnitDTO?
    public var hasVideo: Bool?
    public var videoUrl: String?
    public var beginTimestamp: Int?
    public var sportTypeId: Int?
    public var avgPower: Double?
    public var maxPower: Double?
    public var aerobicTrainingEffect: Double?
    public var anaerobicTrainingEffect: Double?
    public var strokes: Double?
    public var normPower: Double?
    public var leftBalance: Double?
    public var rightBalance: Double?
    public var avgLeftBalance: Double?
    public var max20MinPower: Double?
    public var avgVerticalOscillation: Double?
    public var avgGroundContactTime: Double?
    public var avgStrideLength: Double?
    public var avgFractionalCadence: Double?
    public var maxFractionalCadence: Double?
    public var trainingStressScore: Double?
    public var intensityFactor: Double?
    public var vO2MaxValue: Double?
    public var avgVerticalRatio: Double?
    public var avgGroundContactBalance: Double?
    public var lactateThresholdBpm: Double?
    public var getlactateThresholdSpeed: Double?
    public var maxFtp: Double?
    public var avgStrokeDistance: Double?
    public var avgStrokeCadence: Double?
    public var maxStrokeCadence: Double?
    public var avgStrokes: Double?
    public var minStrokes: Double?
    public var minTemperature: Double?
    public var maxTemperature: Double?
    public var minElevation: Double?
    public var maxElevation: Double?
    public var avgElevation: Double?
    public var avgDoubleCadence: Double?
    public var maxDoubleCadence: Double?
    public var isElevationCorrected: Bool?
    public var summarizedExerciseSets: [SummarizedExerciseSet]?
    public var maxDepth: Double?
    public var avgDepth: Double?
    public var surfaceInterval: Double?
    public var startN2: Double?
    public var endN2: Double?
    public var startCns: Double?
    public var endCns: Double?
    public var isDecoDive: Bool?
    public var summarizedDiveInfo: SummarizedDiveInfoDTO?
    public var diveCount: Int?
    public var activityLikeAuthors: [UserInfoDto]?
    public var avgVerticalSpeed: Double?
    public var maxVerticalSpeed: Double?
    public var floorsClimbed: Double?
    public var floorsDescended: Double?
    public var manufacturer: String?
    public var diveNumber: Int?
    public var locationName: String?
    public var bottomTime: Double?
    public var lapCount: Int?
    public var endLatitude: Double?
    public var endLongitude: Double?
    public var flow: Double?
    public var grit: Double?
    public var jumpCount: Int?
    public var caloriesEstimated: Double?
    public var caloriesConsumed: Double?
    public var waterEstimated: Double?
    public var waterConsumed: Double?
    public var maxAvgPower_1: Int?
    public var maxAvgPower_2: Int?
    public var maxAvgPower_5: Int?
    public var maxAvgPower_10: Int?
    public var maxAvgPower_20: Int?
    public var maxAvgPower_30: Int?
    public var maxAvgPower_60: Int?
    public var maxAvgPower_120: Int?
    public var maxAvgPower_300: Int?
    public var maxAvgPower_600: Int?
    public var maxAvgPower_1200: Int?
    public var maxAvgPower_1800: Int?
    public var maxAvgPower_3600: Int?
    public var maxAvgPower_7200: Int?
    public var maxAvgPower_18000: Int?
    public var excludeFromPowerCurveReports: Bool?
    public var totalSets: Int?
    public var activeSets: Int?
    public var totalReps: Int?
    public var minRespirationRate: Double?
    public var maxRespirationRate: Double?
    public var avgRespirationRate: Double?
    public var trainingEffectLabel: String?
    public var activityTrainingLoad: Double?
    public var avgFlow: Double?
    public var avgGrit: Double?
    public var minActivityLapDuration: Double?
    public var avgStress: Double?
    public var startStress: Double?
    public var endStress: Double?
    public var differenceStress: Double?
    public var maxStress: Double?
    public var aerobicTrainingEffectMessage: String?
    public var anaerobicTrainingEffectMessage: String?
    public var splitSummaries: [MinimalSplitSummaryDTO]?
    public var isManualActivity: Bool?
    public var moderateIntensityMinutes: Int?
    public var vigorousIntensityMinutes: Int?
    public var maxBottomTime: Double?
    public var hasSeedFirstbeatProfile: Bool?
    public var avgGradeAdjustedSpeed: Double?
    public var avgWheelchairCadence: Double?
    public var maxWheelchairCadence: Double?
    public var avgJumpRopeCadence: Double?
    public var maxJumpRopeCadence: Double?
    public var gameName: String?
    public var differenceBodyBattery: Int?
    public var gameType: String?
    public var beginPackWeight: Double?
    public var fastestSplit_1000: Double?
    public var fastestSplit_1609: Double?
    public var fastestSplit_5000: Double?
    public var fastestSplit_10000: Double?
    public var fastestSplit_21098: Double?
    public var fastestSplit_42195: Double?
    public var fastestSplit_40000: Double?
    public var fastestSplit_100: Double?
    public var fastestSplit_400: Double?
    public var fastestSplit_750: Double?
    public var fastestSplit_1500: Double?
    public var fastestSplit_91: Double?
    public var fastestSplit_457: Double?
    public var fastestSplit_914: Double?
    public var fastestSplit_1508: Double?
    public var impactLoad: Double?
    public var avgStepSpeedLoss: Double?
    public var avgStepSpeedLossPercent: Double?
    public var hrTimeInZone_1: Double?
    public var hrTimeInZone_2: Double?
    public var hrTimeInZone_3: Double?
    public var hrTimeInZone_4: Double?
    public var hrTimeInZone_5: Double?
    public var powerTimeInZone_1: Double?
    public var powerTimeInZone_2: Double?
    public var powerTimeInZone_3: Double?
    public var powerTimeInZone_4: Double?
    public var powerTimeInZone_5: Double?
    public var powerTimeInZone_6: Double?
    public var powerTimeInZone_7: Double?
    public var longestPoolApneaInterval: Double?
    public var avgForce: Double?
    public var maxForce: Double?
    public var normalizedForce: Double?
    public var poolApneaBreathHoldDuration: Double?
    public var deviceDisplayUnitsDTO: DeviceDisplayUnitsDTO?
    public var endTimeGMT: String?
    public var qualifyingDive: Bool?
    public var multiDayActivityUUIDs: [String]?
    public var activityUUID: String?
    public var carbonOffset: Double?
    public var packWeightCalories: Int?
    public var standingTime: Double?
    public var seatedTime: Double?
    public var maxStandingPower: Double?
    public var maxSeatedPower: Double?
    public var avgStandingPower: Double?
    public var avgSeatedPower: Double?
    public var parent: Bool?
    public var decoDive: Bool?
    public var elevationCorrected: Bool?
    public var pr: Bool?
    public var manualActivity: Bool?
    public var favorite: Bool?
    public var autoCalcCalories: Bool?

    public init(
        activityId: Int? = nil,
        activityName: String? = nil,
        description: String? = nil,
        startTimeLocal: String? = nil,
        startTimeGMT: String? = nil,
        activityType: ActivityTypeDTO? = nil,
        eventType: EventTypeDTO? = nil,
        comments: [ActivityCommentDTO]? = nil,
        isFavorite: Bool? = nil,
        isPR: Bool? = nil,
        isAutoCalcCalories: Bool? = nil,
        isParent: Bool? = nil,
        parentId: Int? = nil,
        distance: Double? = nil,
        duration: Double? = nil,
        elapsedDuration: Double? = nil,
        movingDuration: Double? = nil,
        elevationGain: Double? = nil,
        elevationLoss: Double? = nil,
        averageSpeed: Double? = nil,
        maxSpeed: Double? = nil,
        startLatitude: Double? = nil,
        startLongitude: Double? = nil,
        hasPolyline: Bool? = nil,
        hasImages: Bool? = nil,
        ownerId: Int? = nil,
        ownerDisplayName: String? = nil,
        ownerFullName: String? = nil,
        ownerProfileImageUrlSmall: String? = nil,
        ownerProfileImageUrlMedium: String? = nil,
        ownerProfileImageUrlLarge: String? = nil,
        calories: Double? = nil,
        bmrCalories: Double? = nil,
        averageHR: Double? = nil,
        maxHR: Double? = nil,
        averageRunningCadenceInStepsPerMinute: Double? = nil,
        maxRunningCadenceInStepsPerMinute: Double? = nil,
        maxLapAvgRunCadence: Double? = nil,
        averageBikingCadenceInRevPerMinute: Double? = nil,
        maxBikingCadenceInRevPerMinute: Double? = nil,
        averageSwimCadenceInStrokesPerMinute: Double? = nil,
        maxSwimCadenceInStrokesPerMinute: Double? = nil,
        averageSwolf: Double? = nil,
        activeLengths: Int? = nil,
        steps: Int? = nil,
        numberOfActivityLikes: Int? = nil,
        numberOfActivityComments: Int? = nil,
        likedByUser: Bool? = nil,
        commentedByUser: Bool? = nil,
        activityLikeDisplayNames: [String]? = nil,
        activityLikeFullNames: [String]? = nil,
        activityLikeProfileImageUrls: [String]? = nil,
        requestorRelationship: String? = nil,
        privacy: AccessControlRuleDTO? = nil,
        poolLength: Double? = nil,
        unitOfPoolLength: UnitDTO? = nil,
        hasVideo: Bool? = nil,
        videoUrl: String? = nil,
        beginTimestamp: Int? = nil,
        sportTypeId: Int? = nil,
        avgPower: Double? = nil,
        maxPower: Double? = nil,
        aerobicTrainingEffect: Double? = nil,
        anaerobicTrainingEffect: Double? = nil,
        strokes: Double? = nil,
        normPower: Double? = nil,
        leftBalance: Double? = nil,
        rightBalance: Double? = nil,
        avgLeftBalance: Double? = nil,
        max20MinPower: Double? = nil,
        avgVerticalOscillation: Double? = nil,
        avgGroundContactTime: Double? = nil,
        avgStrideLength: Double? = nil,
        avgFractionalCadence: Double? = nil,
        maxFractionalCadence: Double? = nil,
        trainingStressScore: Double? = nil,
        intensityFactor: Double? = nil,
        vO2MaxValue: Double? = nil,
        avgVerticalRatio: Double? = nil,
        avgGroundContactBalance: Double? = nil,
        lactateThresholdBpm: Double? = nil,
        getlactateThresholdSpeed: Double? = nil,
        maxFtp: Double? = nil,
        avgStrokeDistance: Double? = nil,
        avgStrokeCadence: Double? = nil,
        maxStrokeCadence: Double? = nil,
        avgStrokes: Double? = nil,
        minStrokes: Double? = nil,
        minTemperature: Double? = nil,
        maxTemperature: Double? = nil,
        minElevation: Double? = nil,
        maxElevation: Double? = nil,
        avgElevation: Double? = nil,
        avgDoubleCadence: Double? = nil,
        maxDoubleCadence: Double? = nil,
        isElevationCorrected: Bool? = nil,
        summarizedExerciseSets: [SummarizedExerciseSet]? = nil,
        maxDepth: Double? = nil,
        avgDepth: Double? = nil,
        surfaceInterval: Double? = nil,
        startN2: Double? = nil,
        endN2: Double? = nil,
        startCns: Double? = nil,
        endCns: Double? = nil,
        isDecoDive: Bool? = nil,
        summarizedDiveInfo: SummarizedDiveInfoDTO? = nil,
        diveCount: Int? = nil,
        activityLikeAuthors: [UserInfoDto]? = nil,
        avgVerticalSpeed: Double? = nil,
        maxVerticalSpeed: Double? = nil,
        floorsClimbed: Double? = nil,
        floorsDescended: Double? = nil,
        manufacturer: String? = nil,
        diveNumber: Int? = nil,
        locationName: String? = nil,
        bottomTime: Double? = nil,
        lapCount: Int? = nil,
        endLatitude: Double? = nil,
        endLongitude: Double? = nil,
        flow: Double? = nil,
        grit: Double? = nil,
        jumpCount: Int? = nil,
        caloriesEstimated: Double? = nil,
        caloriesConsumed: Double? = nil,
        waterEstimated: Double? = nil,
        waterConsumed: Double? = nil,
        maxAvgPower_1: Int? = nil,
        maxAvgPower_2: Int? = nil,
        maxAvgPower_5: Int? = nil,
        maxAvgPower_10: Int? = nil,
        maxAvgPower_20: Int? = nil,
        maxAvgPower_30: Int? = nil,
        maxAvgPower_60: Int? = nil,
        maxAvgPower_120: Int? = nil,
        maxAvgPower_300: Int? = nil,
        maxAvgPower_600: Int? = nil,
        maxAvgPower_1200: Int? = nil,
        maxAvgPower_1800: Int? = nil,
        maxAvgPower_3600: Int? = nil,
        maxAvgPower_7200: Int? = nil,
        maxAvgPower_18000: Int? = nil,
        excludeFromPowerCurveReports: Bool? = nil,
        totalSets: Int? = nil,
        activeSets: Int? = nil,
        totalReps: Int? = nil,
        minRespirationRate: Double? = nil,
        maxRespirationRate: Double? = nil,
        avgRespirationRate: Double? = nil,
        trainingEffectLabel: String? = nil,
        activityTrainingLoad: Double? = nil,
        avgFlow: Double? = nil,
        avgGrit: Double? = nil,
        minActivityLapDuration: Double? = nil,
        avgStress: Double? = nil,
        startStress: Double? = nil,
        endStress: Double? = nil,
        differenceStress: Double? = nil,
        maxStress: Double? = nil,
        aerobicTrainingEffectMessage: String? = nil,
        anaerobicTrainingEffectMessage: String? = nil,
        splitSummaries: [MinimalSplitSummaryDTO]? = nil,
        isManualActivity: Bool? = nil,
        moderateIntensityMinutes: Int? = nil,
        vigorousIntensityMinutes: Int? = nil,
        maxBottomTime: Double? = nil,
        hasSeedFirstbeatProfile: Bool? = nil,
        avgGradeAdjustedSpeed: Double? = nil,
        avgWheelchairCadence: Double? = nil,
        maxWheelchairCadence: Double? = nil,
        avgJumpRopeCadence: Double? = nil,
        maxJumpRopeCadence: Double? = nil,
        gameName: String? = nil,
        differenceBodyBattery: Int? = nil,
        gameType: String? = nil,
        beginPackWeight: Double? = nil,
        fastestSplit_1000: Double? = nil,
        fastestSplit_1609: Double? = nil,
        fastestSplit_5000: Double? = nil,
        fastestSplit_10000: Double? = nil,
        fastestSplit_21098: Double? = nil,
        fastestSplit_42195: Double? = nil,
        fastestSplit_40000: Double? = nil,
        fastestSplit_100: Double? = nil,
        fastestSplit_400: Double? = nil,
        fastestSplit_750: Double? = nil,
        fastestSplit_1500: Double? = nil,
        fastestSplit_91: Double? = nil,
        fastestSplit_457: Double? = nil,
        fastestSplit_914: Double? = nil,
        fastestSplit_1508: Double? = nil,
        impactLoad: Double? = nil,
        avgStepSpeedLoss: Double? = nil,
        avgStepSpeedLossPercent: Double? = nil,
        hrTimeInZone_1: Double? = nil,
        hrTimeInZone_2: Double? = nil,
        hrTimeInZone_3: Double? = nil,
        hrTimeInZone_4: Double? = nil,
        hrTimeInZone_5: Double? = nil,
        powerTimeInZone_1: Double? = nil,
        powerTimeInZone_2: Double? = nil,
        powerTimeInZone_3: Double? = nil,
        powerTimeInZone_4: Double? = nil,
        powerTimeInZone_5: Double? = nil,
        powerTimeInZone_6: Double? = nil,
        powerTimeInZone_7: Double? = nil,
        longestPoolApneaInterval: Double? = nil,
        avgForce: Double? = nil,
        maxForce: Double? = nil,
        normalizedForce: Double? = nil,
        poolApneaBreathHoldDuration: Double? = nil,
        deviceDisplayUnitsDTO: DeviceDisplayUnitsDTO? = nil,
        endTimeGMT: String? = nil,
        qualifyingDive: Bool? = nil,
        multiDayActivityUUIDs: [String]? = nil,
        activityUUID: String? = nil,
        carbonOffset: Double? = nil,
        packWeightCalories: Int? = nil,
        standingTime: Double? = nil,
        seatedTime: Double? = nil,
        maxStandingPower: Double? = nil,
        maxSeatedPower: Double? = nil,
        avgStandingPower: Double? = nil,
        avgSeatedPower: Double? = nil,
        parent: Bool? = nil,
        decoDive: Bool? = nil,
        elevationCorrected: Bool? = nil,
        pr: Bool? = nil,
        manualActivity: Bool? = nil,
        favorite: Bool? = nil,
        autoCalcCalories: Bool? = nil
    ) {
        self.activityId = activityId
        self.activityName = activityName
        self.description = description
        self.startTimeLocal = startTimeLocal
        self.startTimeGMT = startTimeGMT
        self.activityType = activityType
        self.eventType = eventType
        self.comments = comments
        self.isFavorite = isFavorite
        self.isPR = isPR
        self.isAutoCalcCalories = isAutoCalcCalories
        self.isParent = isParent
        self.parentId = parentId
        self.distance = distance
        self.duration = duration
        self.elapsedDuration = elapsedDuration
        self.movingDuration = movingDuration
        self.elevationGain = elevationGain
        self.elevationLoss = elevationLoss
        self.averageSpeed = averageSpeed
        self.maxSpeed = maxSpeed
        self.startLatitude = startLatitude
        self.startLongitude = startLongitude
        self.hasPolyline = hasPolyline
        self.hasImages = hasImages
        self.ownerId = ownerId
        self.ownerDisplayName = ownerDisplayName
        self.ownerFullName = ownerFullName
        self.ownerProfileImageUrlSmall = ownerProfileImageUrlSmall
        self.ownerProfileImageUrlMedium = ownerProfileImageUrlMedium
        self.ownerProfileImageUrlLarge = ownerProfileImageUrlLarge
        self.calories = calories
        self.bmrCalories = bmrCalories
        self.averageHR = averageHR
        self.maxHR = maxHR
        self.averageRunningCadenceInStepsPerMinute = averageRunningCadenceInStepsPerMinute
        self.maxRunningCadenceInStepsPerMinute = maxRunningCadenceInStepsPerMinute
        self.maxLapAvgRunCadence = maxLapAvgRunCadence
        self.averageBikingCadenceInRevPerMinute = averageBikingCadenceInRevPerMinute
        self.maxBikingCadenceInRevPerMinute = maxBikingCadenceInRevPerMinute
        self.averageSwimCadenceInStrokesPerMinute = averageSwimCadenceInStrokesPerMinute
        self.maxSwimCadenceInStrokesPerMinute = maxSwimCadenceInStrokesPerMinute
        self.averageSwolf = averageSwolf
        self.activeLengths = activeLengths
        self.steps = steps
        self.numberOfActivityLikes = numberOfActivityLikes
        self.numberOfActivityComments = numberOfActivityComments
        self.likedByUser = likedByUser
        self.commentedByUser = commentedByUser
        self.activityLikeDisplayNames = activityLikeDisplayNames
        self.activityLikeFullNames = activityLikeFullNames
        self.activityLikeProfileImageUrls = activityLikeProfileImageUrls
        self.requestorRelationship = requestorRelationship
        self.privacy = privacy
        self.poolLength = poolLength
        self.unitOfPoolLength = unitOfPoolLength
        self.hasVideo = hasVideo
        self.videoUrl = videoUrl
        self.beginTimestamp = beginTimestamp
        self.sportTypeId = sportTypeId
        self.avgPower = avgPower
        self.maxPower = maxPower
        self.aerobicTrainingEffect = aerobicTrainingEffect
        self.anaerobicTrainingEffect = anaerobicTrainingEffect
        self.strokes = strokes
        self.normPower = normPower
        self.leftBalance = leftBalance
        self.rightBalance = rightBalance
        self.avgLeftBalance = avgLeftBalance
        self.max20MinPower = max20MinPower
        self.avgVerticalOscillation = avgVerticalOscillation
        self.avgGroundContactTime = avgGroundContactTime
        self.avgStrideLength = avgStrideLength
        self.avgFractionalCadence = avgFractionalCadence
        self.maxFractionalCadence = maxFractionalCadence
        self.trainingStressScore = trainingStressScore
        self.intensityFactor = intensityFactor
        self.vO2MaxValue = vO2MaxValue
        self.avgVerticalRatio = avgVerticalRatio
        self.avgGroundContactBalance = avgGroundContactBalance
        self.lactateThresholdBpm = lactateThresholdBpm
        self.getlactateThresholdSpeed = getlactateThresholdSpeed
        self.maxFtp = maxFtp
        self.avgStrokeDistance = avgStrokeDistance
        self.avgStrokeCadence = avgStrokeCadence
        self.maxStrokeCadence = maxStrokeCadence
        self.avgStrokes = avgStrokes
        self.minStrokes = minStrokes
        self.minTemperature = minTemperature
        self.maxTemperature = maxTemperature
        self.minElevation = minElevation
        self.maxElevation = maxElevation
        self.avgElevation = avgElevation
        self.avgDoubleCadence = avgDoubleCadence
        self.maxDoubleCadence = maxDoubleCadence
        self.isElevationCorrected = isElevationCorrected
        self.summarizedExerciseSets = summarizedExerciseSets
        self.maxDepth = maxDepth
        self.avgDepth = avgDepth
        self.surfaceInterval = surfaceInterval
        self.startN2 = startN2
        self.endN2 = endN2
        self.startCns = startCns
        self.endCns = endCns
        self.isDecoDive = isDecoDive
        self.summarizedDiveInfo = summarizedDiveInfo
        self.diveCount = diveCount
        self.activityLikeAuthors = activityLikeAuthors
        self.avgVerticalSpeed = avgVerticalSpeed
        self.maxVerticalSpeed = maxVerticalSpeed
        self.floorsClimbed = floorsClimbed
        self.floorsDescended = floorsDescended
        self.manufacturer = manufacturer
        self.diveNumber = diveNumber
        self.locationName = locationName
        self.bottomTime = bottomTime
        self.lapCount = lapCount
        self.endLatitude = endLatitude
        self.endLongitude = endLongitude
        self.flow = flow
        self.grit = grit
        self.jumpCount = jumpCount
        self.caloriesEstimated = caloriesEstimated
        self.caloriesConsumed = caloriesConsumed
        self.waterEstimated = waterEstimated
        self.waterConsumed = waterConsumed
        self.maxAvgPower_1 = maxAvgPower_1
        self.maxAvgPower_2 = maxAvgPower_2
        self.maxAvgPower_5 = maxAvgPower_5
        self.maxAvgPower_10 = maxAvgPower_10
        self.maxAvgPower_20 = maxAvgPower_20
        self.maxAvgPower_30 = maxAvgPower_30
        self.maxAvgPower_60 = maxAvgPower_60
        self.maxAvgPower_120 = maxAvgPower_120
        self.maxAvgPower_300 = maxAvgPower_300
        self.maxAvgPower_600 = maxAvgPower_600
        self.maxAvgPower_1200 = maxAvgPower_1200
        self.maxAvgPower_1800 = maxAvgPower_1800
        self.maxAvgPower_3600 = maxAvgPower_3600
        self.maxAvgPower_7200 = maxAvgPower_7200
        self.maxAvgPower_18000 = maxAvgPower_18000
        self.excludeFromPowerCurveReports = excludeFromPowerCurveReports
        self.totalSets = totalSets
        self.activeSets = activeSets
        self.totalReps = totalReps
        self.minRespirationRate = minRespirationRate
        self.maxRespirationRate = maxRespirationRate
        self.avgRespirationRate = avgRespirationRate
        self.trainingEffectLabel = trainingEffectLabel
        self.activityTrainingLoad = activityTrainingLoad
        self.avgFlow = avgFlow
        self.avgGrit = avgGrit
        self.minActivityLapDuration = minActivityLapDuration
        self.avgStress = avgStress
        self.startStress = startStress
        self.endStress = endStress
        self.differenceStress = differenceStress
        self.maxStress = maxStress
        self.aerobicTrainingEffectMessage = aerobicTrainingEffectMessage
        self.anaerobicTrainingEffectMessage = anaerobicTrainingEffectMessage
        self.splitSummaries = splitSummaries
        self.isManualActivity = isManualActivity
        self.moderateIntensityMinutes = moderateIntensityMinutes
        self.vigorousIntensityMinutes = vigorousIntensityMinutes
        self.maxBottomTime = maxBottomTime
        self.hasSeedFirstbeatProfile = hasSeedFirstbeatProfile
        self.avgGradeAdjustedSpeed = avgGradeAdjustedSpeed
        self.avgWheelchairCadence = avgWheelchairCadence
        self.maxWheelchairCadence = maxWheelchairCadence
        self.avgJumpRopeCadence = avgJumpRopeCadence
        self.maxJumpRopeCadence = maxJumpRopeCadence
        self.gameName = gameName
        self.differenceBodyBattery = differenceBodyBattery
        self.gameType = gameType
        self.beginPackWeight = beginPackWeight
        self.fastestSplit_1000 = fastestSplit_1000
        self.fastestSplit_1609 = fastestSplit_1609
        self.fastestSplit_5000 = fastestSplit_5000
        self.fastestSplit_10000 = fastestSplit_10000
        self.fastestSplit_21098 = fastestSplit_21098
        self.fastestSplit_42195 = fastestSplit_42195
        self.fastestSplit_40000 = fastestSplit_40000
        self.fastestSplit_100 = fastestSplit_100
        self.fastestSplit_400 = fastestSplit_400
        self.fastestSplit_750 = fastestSplit_750
        self.fastestSplit_1500 = fastestSplit_1500
        self.fastestSplit_91 = fastestSplit_91
        self.fastestSplit_457 = fastestSplit_457
        self.fastestSplit_914 = fastestSplit_914
        self.fastestSplit_1508 = fastestSplit_1508
        self.impactLoad = impactLoad
        self.avgStepSpeedLoss = avgStepSpeedLoss
        self.avgStepSpeedLossPercent = avgStepSpeedLossPercent
        self.hrTimeInZone_1 = hrTimeInZone_1
        self.hrTimeInZone_2 = hrTimeInZone_2
        self.hrTimeInZone_3 = hrTimeInZone_3
        self.hrTimeInZone_4 = hrTimeInZone_4
        self.hrTimeInZone_5 = hrTimeInZone_5
        self.powerTimeInZone_1 = powerTimeInZone_1
        self.powerTimeInZone_2 = powerTimeInZone_2
        self.powerTimeInZone_3 = powerTimeInZone_3
        self.powerTimeInZone_4 = powerTimeInZone_4
        self.powerTimeInZone_5 = powerTimeInZone_5
        self.powerTimeInZone_6 = powerTimeInZone_6
        self.powerTimeInZone_7 = powerTimeInZone_7
        self.longestPoolApneaInterval = longestPoolApneaInterval
        self.avgForce = avgForce
        self.maxForce = maxForce
        self.normalizedForce = normalizedForce
        self.poolApneaBreathHoldDuration = poolApneaBreathHoldDuration
        self.deviceDisplayUnitsDTO = deviceDisplayUnitsDTO
        self.endTimeGMT = endTimeGMT
        self.qualifyingDive = qualifyingDive
        self.multiDayActivityUUIDs = multiDayActivityUUIDs
        self.activityUUID = activityUUID
        self.carbonOffset = carbonOffset
        self.packWeightCalories = packWeightCalories
        self.standingTime = standingTime
        self.seatedTime = seatedTime
        self.maxStandingPower = maxStandingPower
        self.maxSeatedPower = maxSeatedPower
        self.avgStandingPower = avgStandingPower
        self.avgSeatedPower = avgSeatedPower
        self.parent = parent
        self.decoDive = decoDive
        self.elevationCorrected = elevationCorrected
        self.pr = pr
        self.manualActivity = manualActivity
        self.favorite = favorite
        self.autoCalcCalories = autoCalcCalories
    }

    enum CodingKeys: String, CodingKey {
        case activityId
        case activityName
        case description
        case startTimeLocal
        case startTimeGMT
        case activityType
        case eventType
        case comments
        case isFavorite
        case isPR
        case isAutoCalcCalories
        case isParent
        case parentId
        case distance
        case duration
        case elapsedDuration
        case movingDuration
        case elevationGain
        case elevationLoss
        case averageSpeed
        case maxSpeed
        case startLatitude
        case startLongitude
        case hasPolyline
        case hasImages
        case ownerId
        case ownerDisplayName
        case ownerFullName
        case ownerProfileImageUrlSmall
        case ownerProfileImageUrlMedium
        case ownerProfileImageUrlLarge
        case calories
        case bmrCalories
        case averageHR
        case maxHR
        case averageRunningCadenceInStepsPerMinute
        case maxRunningCadenceInStepsPerMinute
        case maxLapAvgRunCadence
        case averageBikingCadenceInRevPerMinute
        case maxBikingCadenceInRevPerMinute
        case averageSwimCadenceInStrokesPerMinute
        case maxSwimCadenceInStrokesPerMinute
        case averageSwolf
        case activeLengths
        case steps
        case numberOfActivityLikes
        case numberOfActivityComments
        case likedByUser
        case commentedByUser
        case activityLikeDisplayNames
        case activityLikeFullNames
        case activityLikeProfileImageUrls
        case requestorRelationship
        case privacy
        case poolLength
        case unitOfPoolLength
        case hasVideo
        case videoUrl
        case beginTimestamp
        case sportTypeId
        case avgPower
        case maxPower
        case aerobicTrainingEffect
        case anaerobicTrainingEffect
        case strokes
        case normPower
        case leftBalance
        case rightBalance
        case avgLeftBalance
        case max20MinPower
        case avgVerticalOscillation
        case avgGroundContactTime
        case avgStrideLength
        case avgFractionalCadence
        case maxFractionalCadence
        case trainingStressScore
        case intensityFactor
        case vO2MaxValue
        case avgVerticalRatio
        case avgGroundContactBalance
        case lactateThresholdBpm
        case getlactateThresholdSpeed
        case maxFtp
        case avgStrokeDistance
        case avgStrokeCadence
        case maxStrokeCadence
        case avgStrokes
        case minStrokes
        case minTemperature
        case maxTemperature
        case minElevation
        case maxElevation
        case avgElevation
        case avgDoubleCadence
        case maxDoubleCadence
        case isElevationCorrected
        case summarizedExerciseSets
        case maxDepth
        case avgDepth
        case surfaceInterval
        case startN2
        case endN2
        case startCns
        case endCns
        case isDecoDive
        case summarizedDiveInfo
        case diveCount
        case activityLikeAuthors
        case avgVerticalSpeed
        case maxVerticalSpeed
        case floorsClimbed
        case floorsDescended
        case manufacturer
        case diveNumber
        case locationName
        case bottomTime
        case lapCount
        case endLatitude
        case endLongitude
        case flow
        case grit
        case jumpCount
        case caloriesEstimated
        case caloriesConsumed
        case waterEstimated
        case waterConsumed
        case maxAvgPower_1
        case maxAvgPower_2
        case maxAvgPower_5
        case maxAvgPower_10
        case maxAvgPower_20
        case maxAvgPower_30
        case maxAvgPower_60
        case maxAvgPower_120
        case maxAvgPower_300
        case maxAvgPower_600
        case maxAvgPower_1200
        case maxAvgPower_1800
        case maxAvgPower_3600
        case maxAvgPower_7200
        case maxAvgPower_18000
        case excludeFromPowerCurveReports
        case totalSets
        case activeSets
        case totalReps
        case minRespirationRate
        case maxRespirationRate
        case avgRespirationRate
        case trainingEffectLabel
        case activityTrainingLoad
        case avgFlow
        case avgGrit
        case minActivityLapDuration
        case avgStress
        case startStress
        case endStress
        case differenceStress
        case maxStress
        case aerobicTrainingEffectMessage
        case anaerobicTrainingEffectMessage
        case splitSummaries
        case isManualActivity
        case moderateIntensityMinutes
        case vigorousIntensityMinutes
        case maxBottomTime
        case hasSeedFirstbeatProfile
        case avgGradeAdjustedSpeed
        case avgWheelchairCadence
        case maxWheelchairCadence
        case avgJumpRopeCadence
        case maxJumpRopeCadence
        case gameName
        case differenceBodyBattery
        case gameType
        case beginPackWeight
        case fastestSplit_1000
        case fastestSplit_1609
        case fastestSplit_5000
        case fastestSplit_10000
        case fastestSplit_21098
        case fastestSplit_42195
        case fastestSplit_40000
        case fastestSplit_100
        case fastestSplit_400
        case fastestSplit_750
        case fastestSplit_1500
        case fastestSplit_91
        case fastestSplit_457
        case fastestSplit_914
        case fastestSplit_1508
        case impactLoad
        case avgStepSpeedLoss
        case avgStepSpeedLossPercent
        case hrTimeInZone_1
        case hrTimeInZone_2
        case hrTimeInZone_3
        case hrTimeInZone_4
        case hrTimeInZone_5
        case powerTimeInZone_1
        case powerTimeInZone_2
        case powerTimeInZone_3
        case powerTimeInZone_4
        case powerTimeInZone_5
        case powerTimeInZone_6
        case powerTimeInZone_7
        case longestPoolApneaInterval
        case avgForce
        case maxForce
        case normalizedForce
        case poolApneaBreathHoldDuration
        case deviceDisplayUnitsDTO
        case endTimeGMT
        case qualifyingDive
        case multiDayActivityUUIDs
        case activityUUID
        case carbonOffset
        case packWeightCalories
        case standingTime
        case seatedTime
        case maxStandingPower
        case maxSeatedPower
        case avgStandingPower
        case avgSeatedPower
        case parent
        case decoDive
        case elevationCorrected
        case pr
        case manualActivity
        case favorite
        case autoCalcCalories
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.activityId = container.lenient(Int.self, forKey: .activityId)
        self.activityName = container.lenient(String.self, forKey: .activityName)
        self.description = container.lenient(String.self, forKey: .description)
        self.startTimeLocal = container.lenient(String.self, forKey: .startTimeLocal)
        self.startTimeGMT = container.lenient(String.self, forKey: .startTimeGMT)
        self.activityType = container.lenient(ActivityTypeDTO.self, forKey: .activityType)
        self.eventType = container.lenient(EventTypeDTO.self, forKey: .eventType)
        self.comments = container.lenientArray(ActivityCommentDTO.self, forKey: .comments)
        self.isFavorite = container.lenient(Bool.self, forKey: .isFavorite)
        self.isPR = container.lenient(Bool.self, forKey: .isPR)
        self.isAutoCalcCalories = container.lenient(Bool.self, forKey: .isAutoCalcCalories)
        self.isParent = container.lenient(Bool.self, forKey: .isParent)
        self.parentId = container.lenient(Int.self, forKey: .parentId)
        self.distance = container.lenient(Double.self, forKey: .distance)
        self.duration = container.lenient(Double.self, forKey: .duration)
        self.elapsedDuration = container.lenient(Double.self, forKey: .elapsedDuration)
        self.movingDuration = container.lenient(Double.self, forKey: .movingDuration)
        self.elevationGain = container.lenient(Double.self, forKey: .elevationGain)
        self.elevationLoss = container.lenient(Double.self, forKey: .elevationLoss)
        self.averageSpeed = container.lenient(Double.self, forKey: .averageSpeed)
        self.maxSpeed = container.lenient(Double.self, forKey: .maxSpeed)
        self.startLatitude = container.lenient(Double.self, forKey: .startLatitude)
        self.startLongitude = container.lenient(Double.self, forKey: .startLongitude)
        self.hasPolyline = container.lenient(Bool.self, forKey: .hasPolyline)
        self.hasImages = container.lenient(Bool.self, forKey: .hasImages)
        self.ownerId = container.lenient(Int.self, forKey: .ownerId)
        self.ownerDisplayName = container.lenient(String.self, forKey: .ownerDisplayName)
        self.ownerFullName = container.lenient(String.self, forKey: .ownerFullName)
        self.ownerProfileImageUrlSmall = container.lenient(String.self, forKey: .ownerProfileImageUrlSmall)
        self.ownerProfileImageUrlMedium = container.lenient(String.self, forKey: .ownerProfileImageUrlMedium)
        self.ownerProfileImageUrlLarge = container.lenient(String.self, forKey: .ownerProfileImageUrlLarge)
        self.calories = container.lenient(Double.self, forKey: .calories)
        self.bmrCalories = container.lenient(Double.self, forKey: .bmrCalories)
        self.averageHR = container.lenient(Double.self, forKey: .averageHR)
        self.maxHR = container.lenient(Double.self, forKey: .maxHR)
        self.averageRunningCadenceInStepsPerMinute = container.lenient(Double.self, forKey: .averageRunningCadenceInStepsPerMinute)
        self.maxRunningCadenceInStepsPerMinute = container.lenient(Double.self, forKey: .maxRunningCadenceInStepsPerMinute)
        self.maxLapAvgRunCadence = container.lenient(Double.self, forKey: .maxLapAvgRunCadence)
        self.averageBikingCadenceInRevPerMinute = container.lenient(Double.self, forKey: .averageBikingCadenceInRevPerMinute)
        self.maxBikingCadenceInRevPerMinute = container.lenient(Double.self, forKey: .maxBikingCadenceInRevPerMinute)
        self.averageSwimCadenceInStrokesPerMinute = container.lenient(Double.self, forKey: .averageSwimCadenceInStrokesPerMinute)
        self.maxSwimCadenceInStrokesPerMinute = container.lenient(Double.self, forKey: .maxSwimCadenceInStrokesPerMinute)
        self.averageSwolf = container.lenient(Double.self, forKey: .averageSwolf)
        self.activeLengths = container.lenient(Int.self, forKey: .activeLengths)
        self.steps = container.lenient(Int.self, forKey: .steps)
        self.numberOfActivityLikes = container.lenient(Int.self, forKey: .numberOfActivityLikes)
        self.numberOfActivityComments = container.lenient(Int.self, forKey: .numberOfActivityComments)
        self.likedByUser = container.lenient(Bool.self, forKey: .likedByUser)
        self.commentedByUser = container.lenient(Bool.self, forKey: .commentedByUser)
        self.activityLikeDisplayNames = container.lenientArray(String.self, forKey: .activityLikeDisplayNames)
        self.activityLikeFullNames = container.lenientArray(String.self, forKey: .activityLikeFullNames)
        self.activityLikeProfileImageUrls = container.lenientArray(String.self, forKey: .activityLikeProfileImageUrls)
        self.requestorRelationship = container.lenient(String.self, forKey: .requestorRelationship)
        self.privacy = container.lenient(AccessControlRuleDTO.self, forKey: .privacy)
        self.poolLength = container.lenient(Double.self, forKey: .poolLength)
        self.unitOfPoolLength = container.lenient(UnitDTO.self, forKey: .unitOfPoolLength)
        self.hasVideo = container.lenient(Bool.self, forKey: .hasVideo)
        self.videoUrl = container.lenient(String.self, forKey: .videoUrl)
        self.beginTimestamp = container.lenient(Int.self, forKey: .beginTimestamp)
        self.sportTypeId = container.lenient(Int.self, forKey: .sportTypeId)
        self.avgPower = container.lenient(Double.self, forKey: .avgPower)
        self.maxPower = container.lenient(Double.self, forKey: .maxPower)
        self.aerobicTrainingEffect = container.lenient(Double.self, forKey: .aerobicTrainingEffect)
        self.anaerobicTrainingEffect = container.lenient(Double.self, forKey: .anaerobicTrainingEffect)
        self.strokes = container.lenient(Double.self, forKey: .strokes)
        self.normPower = container.lenient(Double.self, forKey: .normPower)
        self.leftBalance = container.lenient(Double.self, forKey: .leftBalance)
        self.rightBalance = container.lenient(Double.self, forKey: .rightBalance)
        self.avgLeftBalance = container.lenient(Double.self, forKey: .avgLeftBalance)
        self.max20MinPower = container.lenient(Double.self, forKey: .max20MinPower)
        self.avgVerticalOscillation = container.lenient(Double.self, forKey: .avgVerticalOscillation)
        self.avgGroundContactTime = container.lenient(Double.self, forKey: .avgGroundContactTime)
        self.avgStrideLength = container.lenient(Double.self, forKey: .avgStrideLength)
        self.avgFractionalCadence = container.lenient(Double.self, forKey: .avgFractionalCadence)
        self.maxFractionalCadence = container.lenient(Double.self, forKey: .maxFractionalCadence)
        self.trainingStressScore = container.lenient(Double.self, forKey: .trainingStressScore)
        self.intensityFactor = container.lenient(Double.self, forKey: .intensityFactor)
        self.vO2MaxValue = container.lenient(Double.self, forKey: .vO2MaxValue)
        self.avgVerticalRatio = container.lenient(Double.self, forKey: .avgVerticalRatio)
        self.avgGroundContactBalance = container.lenient(Double.self, forKey: .avgGroundContactBalance)
        self.lactateThresholdBpm = container.lenient(Double.self, forKey: .lactateThresholdBpm)
        self.getlactateThresholdSpeed = container.lenient(Double.self, forKey: .getlactateThresholdSpeed)
        self.maxFtp = container.lenient(Double.self, forKey: .maxFtp)
        self.avgStrokeDistance = container.lenient(Double.self, forKey: .avgStrokeDistance)
        self.avgStrokeCadence = container.lenient(Double.self, forKey: .avgStrokeCadence)
        self.maxStrokeCadence = container.lenient(Double.self, forKey: .maxStrokeCadence)
        self.avgStrokes = container.lenient(Double.self, forKey: .avgStrokes)
        self.minStrokes = container.lenient(Double.self, forKey: .minStrokes)
        self.minTemperature = container.lenient(Double.self, forKey: .minTemperature)
        self.maxTemperature = container.lenient(Double.self, forKey: .maxTemperature)
        self.minElevation = container.lenient(Double.self, forKey: .minElevation)
        self.maxElevation = container.lenient(Double.self, forKey: .maxElevation)
        self.avgElevation = container.lenient(Double.self, forKey: .avgElevation)
        self.avgDoubleCadence = container.lenient(Double.self, forKey: .avgDoubleCadence)
        self.maxDoubleCadence = container.lenient(Double.self, forKey: .maxDoubleCadence)
        self.isElevationCorrected = container.lenient(Bool.self, forKey: .isElevationCorrected)
        self.summarizedExerciseSets = container.lenientArray(SummarizedExerciseSet.self, forKey: .summarizedExerciseSets)
        self.maxDepth = container.lenient(Double.self, forKey: .maxDepth)
        self.avgDepth = container.lenient(Double.self, forKey: .avgDepth)
        self.surfaceInterval = container.lenient(Double.self, forKey: .surfaceInterval)
        self.startN2 = container.lenient(Double.self, forKey: .startN2)
        self.endN2 = container.lenient(Double.self, forKey: .endN2)
        self.startCns = container.lenient(Double.self, forKey: .startCns)
        self.endCns = container.lenient(Double.self, forKey: .endCns)
        self.isDecoDive = container.lenient(Bool.self, forKey: .isDecoDive)
        self.summarizedDiveInfo = container.lenient(SummarizedDiveInfoDTO.self, forKey: .summarizedDiveInfo)
        self.diveCount = container.lenient(Int.self, forKey: .diveCount)
        self.activityLikeAuthors = container.lenientArray(UserInfoDto.self, forKey: .activityLikeAuthors)
        self.avgVerticalSpeed = container.lenient(Double.self, forKey: .avgVerticalSpeed)
        self.maxVerticalSpeed = container.lenient(Double.self, forKey: .maxVerticalSpeed)
        self.floorsClimbed = container.lenient(Double.self, forKey: .floorsClimbed)
        self.floorsDescended = container.lenient(Double.self, forKey: .floorsDescended)
        self.manufacturer = container.lenient(String.self, forKey: .manufacturer)
        self.diveNumber = container.lenient(Int.self, forKey: .diveNumber)
        self.locationName = container.lenient(String.self, forKey: .locationName)
        self.bottomTime = container.lenient(Double.self, forKey: .bottomTime)
        self.lapCount = container.lenient(Int.self, forKey: .lapCount)
        self.endLatitude = container.lenient(Double.self, forKey: .endLatitude)
        self.endLongitude = container.lenient(Double.self, forKey: .endLongitude)
        self.flow = container.lenient(Double.self, forKey: .flow)
        self.grit = container.lenient(Double.self, forKey: .grit)
        self.jumpCount = container.lenient(Int.self, forKey: .jumpCount)
        self.caloriesEstimated = container.lenient(Double.self, forKey: .caloriesEstimated)
        self.caloriesConsumed = container.lenient(Double.self, forKey: .caloriesConsumed)
        self.waterEstimated = container.lenient(Double.self, forKey: .waterEstimated)
        self.waterConsumed = container.lenient(Double.self, forKey: .waterConsumed)
        self.maxAvgPower_1 = container.lenient(Int.self, forKey: .maxAvgPower_1)
        self.maxAvgPower_2 = container.lenient(Int.self, forKey: .maxAvgPower_2)
        self.maxAvgPower_5 = container.lenient(Int.self, forKey: .maxAvgPower_5)
        self.maxAvgPower_10 = container.lenient(Int.self, forKey: .maxAvgPower_10)
        self.maxAvgPower_20 = container.lenient(Int.self, forKey: .maxAvgPower_20)
        self.maxAvgPower_30 = container.lenient(Int.self, forKey: .maxAvgPower_30)
        self.maxAvgPower_60 = container.lenient(Int.self, forKey: .maxAvgPower_60)
        self.maxAvgPower_120 = container.lenient(Int.self, forKey: .maxAvgPower_120)
        self.maxAvgPower_300 = container.lenient(Int.self, forKey: .maxAvgPower_300)
        self.maxAvgPower_600 = container.lenient(Int.self, forKey: .maxAvgPower_600)
        self.maxAvgPower_1200 = container.lenient(Int.self, forKey: .maxAvgPower_1200)
        self.maxAvgPower_1800 = container.lenient(Int.self, forKey: .maxAvgPower_1800)
        self.maxAvgPower_3600 = container.lenient(Int.self, forKey: .maxAvgPower_3600)
        self.maxAvgPower_7200 = container.lenient(Int.self, forKey: .maxAvgPower_7200)
        self.maxAvgPower_18000 = container.lenient(Int.self, forKey: .maxAvgPower_18000)
        self.excludeFromPowerCurveReports = container.lenient(Bool.self, forKey: .excludeFromPowerCurveReports)
        self.totalSets = container.lenient(Int.self, forKey: .totalSets)
        self.activeSets = container.lenient(Int.self, forKey: .activeSets)
        self.totalReps = container.lenient(Int.self, forKey: .totalReps)
        self.minRespirationRate = container.lenient(Double.self, forKey: .minRespirationRate)
        self.maxRespirationRate = container.lenient(Double.self, forKey: .maxRespirationRate)
        self.avgRespirationRate = container.lenient(Double.self, forKey: .avgRespirationRate)
        self.trainingEffectLabel = container.lenient(String.self, forKey: .trainingEffectLabel)
        self.activityTrainingLoad = container.lenient(Double.self, forKey: .activityTrainingLoad)
        self.avgFlow = container.lenient(Double.self, forKey: .avgFlow)
        self.avgGrit = container.lenient(Double.self, forKey: .avgGrit)
        self.minActivityLapDuration = container.lenient(Double.self, forKey: .minActivityLapDuration)
        self.avgStress = container.lenient(Double.self, forKey: .avgStress)
        self.startStress = container.lenient(Double.self, forKey: .startStress)
        self.endStress = container.lenient(Double.self, forKey: .endStress)
        self.differenceStress = container.lenient(Double.self, forKey: .differenceStress)
        self.maxStress = container.lenient(Double.self, forKey: .maxStress)
        self.aerobicTrainingEffectMessage = container.lenient(String.self, forKey: .aerobicTrainingEffectMessage)
        self.anaerobicTrainingEffectMessage = container.lenient(String.self, forKey: .anaerobicTrainingEffectMessage)
        self.splitSummaries = container.lenientArray(MinimalSplitSummaryDTO.self, forKey: .splitSummaries)
        self.isManualActivity = container.lenient(Bool.self, forKey: .isManualActivity)
        self.moderateIntensityMinutes = container.lenient(Int.self, forKey: .moderateIntensityMinutes)
        self.vigorousIntensityMinutes = container.lenient(Int.self, forKey: .vigorousIntensityMinutes)
        self.maxBottomTime = container.lenient(Double.self, forKey: .maxBottomTime)
        self.hasSeedFirstbeatProfile = container.lenient(Bool.self, forKey: .hasSeedFirstbeatProfile)
        self.avgGradeAdjustedSpeed = container.lenient(Double.self, forKey: .avgGradeAdjustedSpeed)
        self.avgWheelchairCadence = container.lenient(Double.self, forKey: .avgWheelchairCadence)
        self.maxWheelchairCadence = container.lenient(Double.self, forKey: .maxWheelchairCadence)
        self.avgJumpRopeCadence = container.lenient(Double.self, forKey: .avgJumpRopeCadence)
        self.maxJumpRopeCadence = container.lenient(Double.self, forKey: .maxJumpRopeCadence)
        self.gameName = container.lenient(String.self, forKey: .gameName)
        self.differenceBodyBattery = container.lenient(Int.self, forKey: .differenceBodyBattery)
        self.gameType = container.lenient(String.self, forKey: .gameType)
        self.beginPackWeight = container.lenient(Double.self, forKey: .beginPackWeight)
        self.fastestSplit_1000 = container.lenient(Double.self, forKey: .fastestSplit_1000)
        self.fastestSplit_1609 = container.lenient(Double.self, forKey: .fastestSplit_1609)
        self.fastestSplit_5000 = container.lenient(Double.self, forKey: .fastestSplit_5000)
        self.fastestSplit_10000 = container.lenient(Double.self, forKey: .fastestSplit_10000)
        self.fastestSplit_21098 = container.lenient(Double.self, forKey: .fastestSplit_21098)
        self.fastestSplit_42195 = container.lenient(Double.self, forKey: .fastestSplit_42195)
        self.fastestSplit_40000 = container.lenient(Double.self, forKey: .fastestSplit_40000)
        self.fastestSplit_100 = container.lenient(Double.self, forKey: .fastestSplit_100)
        self.fastestSplit_400 = container.lenient(Double.self, forKey: .fastestSplit_400)
        self.fastestSplit_750 = container.lenient(Double.self, forKey: .fastestSplit_750)
        self.fastestSplit_1500 = container.lenient(Double.self, forKey: .fastestSplit_1500)
        self.fastestSplit_91 = container.lenient(Double.self, forKey: .fastestSplit_91)
        self.fastestSplit_457 = container.lenient(Double.self, forKey: .fastestSplit_457)
        self.fastestSplit_914 = container.lenient(Double.self, forKey: .fastestSplit_914)
        self.fastestSplit_1508 = container.lenient(Double.self, forKey: .fastestSplit_1508)
        self.impactLoad = container.lenient(Double.self, forKey: .impactLoad)
        self.avgStepSpeedLoss = container.lenient(Double.self, forKey: .avgStepSpeedLoss)
        self.avgStepSpeedLossPercent = container.lenient(Double.self, forKey: .avgStepSpeedLossPercent)
        self.hrTimeInZone_1 = container.lenient(Double.self, forKey: .hrTimeInZone_1)
        self.hrTimeInZone_2 = container.lenient(Double.self, forKey: .hrTimeInZone_2)
        self.hrTimeInZone_3 = container.lenient(Double.self, forKey: .hrTimeInZone_3)
        self.hrTimeInZone_4 = container.lenient(Double.self, forKey: .hrTimeInZone_4)
        self.hrTimeInZone_5 = container.lenient(Double.self, forKey: .hrTimeInZone_5)
        self.powerTimeInZone_1 = container.lenient(Double.self, forKey: .powerTimeInZone_1)
        self.powerTimeInZone_2 = container.lenient(Double.self, forKey: .powerTimeInZone_2)
        self.powerTimeInZone_3 = container.lenient(Double.self, forKey: .powerTimeInZone_3)
        self.powerTimeInZone_4 = container.lenient(Double.self, forKey: .powerTimeInZone_4)
        self.powerTimeInZone_5 = container.lenient(Double.self, forKey: .powerTimeInZone_5)
        self.powerTimeInZone_6 = container.lenient(Double.self, forKey: .powerTimeInZone_6)
        self.powerTimeInZone_7 = container.lenient(Double.self, forKey: .powerTimeInZone_7)
        self.longestPoolApneaInterval = container.lenient(Double.self, forKey: .longestPoolApneaInterval)
        self.avgForce = container.lenient(Double.self, forKey: .avgForce)
        self.maxForce = container.lenient(Double.self, forKey: .maxForce)
        self.normalizedForce = container.lenient(Double.self, forKey: .normalizedForce)
        self.poolApneaBreathHoldDuration = container.lenient(Double.self, forKey: .poolApneaBreathHoldDuration)
        self.deviceDisplayUnitsDTO = container.lenient(DeviceDisplayUnitsDTO.self, forKey: .deviceDisplayUnitsDTO)
        self.endTimeGMT = container.lenient(String.self, forKey: .endTimeGMT)
        self.qualifyingDive = container.lenient(Bool.self, forKey: .qualifyingDive)
        self.multiDayActivityUUIDs = container.lenientArray(String.self, forKey: .multiDayActivityUUIDs)
        self.activityUUID = container.lenient(String.self, forKey: .activityUUID)
        self.carbonOffset = container.lenient(Double.self, forKey: .carbonOffset)
        self.packWeightCalories = container.lenient(Int.self, forKey: .packWeightCalories)
        self.standingTime = container.lenient(Double.self, forKey: .standingTime)
        self.seatedTime = container.lenient(Double.self, forKey: .seatedTime)
        self.maxStandingPower = container.lenient(Double.self, forKey: .maxStandingPower)
        self.maxSeatedPower = container.lenient(Double.self, forKey: .maxSeatedPower)
        self.avgStandingPower = container.lenient(Double.self, forKey: .avgStandingPower)
        self.avgSeatedPower = container.lenient(Double.self, forKey: .avgSeatedPower)
        self.parent = container.lenient(Bool.self, forKey: .parent)
        self.decoDive = container.lenient(Bool.self, forKey: .decoDive)
        self.elevationCorrected = container.lenient(Bool.self, forKey: .elevationCorrected)
        self.pr = container.lenient(Bool.self, forKey: .pr)
        self.manualActivity = container.lenient(Bool.self, forKey: .manualActivity)
        self.favorite = container.lenient(Bool.self, forKey: .favorite)
        self.autoCalcCalories = container.lenient(Bool.self, forKey: .autoCalcCalories)
    }
}
