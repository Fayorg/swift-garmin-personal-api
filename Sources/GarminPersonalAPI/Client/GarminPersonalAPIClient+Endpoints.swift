import Foundation

extension GarminPersonalAPIClient {
    public func activityTypes() async throws -> [SimpleActivityTypeDTO] {
        try await send(.activityTypes)
    }

    public func activity(id: Int) async throws -> ActivitySummaryDTO {
        try await send(.activity(id: id))
    }

    public func activityWorkouts(id: Int) async throws -> [ActivityWorkoutDTO] {
        try await send(.activityWorkouts(id: id))
    }

    public func searchActivities(_ query: ActivitySearchQuery) async throws -> [SummarizedActivityDTO] {
        try await send(.searchActivities(query))
    }

    public func allActivities(
        from: CalendarDate? = nil,
        to: CalendarDate? = nil,
        pageSize: Int = 99
    ) -> AsyncThrowingStream<SummarizedActivityDTO, any Error> {
        let pages = activityPages(from: from, to: to, pageSize: pageSize)
        return AsyncThrowingStream { continuation in
            let task = Task {
                do {
                    for try await page in pages {
                        for activity in page {
                            continuation.yield(activity)
                        }
                    }
                    continuation.finish()
                } catch {
                    continuation.finish(throwing: error)
                }
            }
            continuation.onTermination = { _ in
                task.cancel()
            }
        }
    }

    public func activityPages(
        from: CalendarDate? = nil,
        to: CalendarDate? = nil,
        pageSize: Int = 99
    ) -> AsyncThrowingStream<[SummarizedActivityDTO], any Error> {
        let size = max(1, pageSize)
        return AsyncThrowingStream { continuation in
            let task = Task {
                do {
                    var start = 0
                    while true {
                        try Task.checkCancellation()
                        var query = ActivitySearchQuery(start: start, limit: size, startDate: from, endDate: to)
                        query.sortOrder = "asc"
                        let page = try await self.send(.searchActivities(query))
                        if !page.isEmpty {
                            continuation.yield(page)
                        }
                        if page.count < size {
                            break
                        }
                        start += page.count
                    }
                    continuation.finish()
                } catch {
                    continuation.finish(throwing: error)
                }
            }
            continuation.onTermination = { _ in
                task.cancel()
            }
        }
    }

    public func downloadActivityFile(id: Int) async throws -> Data {
        try await send(.activityFile(id: id))
    }

    public func wellnessActivitySummaries(from: CalendarDate, to: CalendarDate) async throws -> [WellnessActivitySummaryDTO] {
        try await send(.wellnessActivitySummaries(from: from, to: to))
    }

    public func heartRateZones(generateDefaults: Bool? = nil) async throws -> [HeartRateZonesDTO] {
        try await send(.heartRateZones(generateDefaults: generateDefaults))
    }

    public func fitnessAge(on date: CalendarDate, fullHistoryScan: Bool? = nil) async throws -> FitnessAgeDTO? {
        try await send(.fitnessAge(on: date, fullHistoryScan: fullHistoryScan))
    }

    public func weightGoals(from: CalendarDate, to: CalendarDate) async throws -> UserGoalsRangeDTO {
        try await send(.weightGoals(from: from, to: to))
    }

    public func hrv(on date: CalendarDate) async throws -> HrvChartDTO? {
        try await send(.hrv(on: date))
    }

    public func hrvDaily(from: CalendarDate, to: CalendarDate) async throws -> HrvDailySummaryDTO? {
        try await send(.hrvDaily(from: from, to: to))
    }

    public func maxMet(from: CalendarDate, to: CalendarDate, sports: [String]? = nil) async throws -> [MaxMetDTO] {
        try await send(.maxMet(from: from, to: to, sports: sports))
    }

    public func foodLogs(
        on date: CalendarDate,
        includeGoals: Bool? = nil,
        includeNutrition: Bool? = nil,
        includeMedia: Bool? = nil,
        mealId: Int? = nil
    ) async throws -> DailyNutritionSummaryDTO {
        try await send(.foodLogs(
            on: date,
            includeGoals: includeGoals,
            includeNutrition: includeNutrition,
            includeMedia: includeMedia,
            mealId: mealId
        ))
    }

    public func menstrualCycleSummary(on date: CalendarDate) async throws -> MenstrualCycleSummaryDTO? {
        try await send(.menstrualCycleSummary(on: date))
    }

    public func menstrualCycleDayView(
        on date: CalendarDate,
        todayDate: CalendarDate? = nil,
        reducedResponse: Bool? = nil,
        skipBabyMovement: Bool? = nil,
        includeAnalysis: Bool? = nil
    ) async throws -> DetailedMenstrualCycleDayDTO? {
        try await send(.menstrualCycleDayView(
            on: date,
            todayDate: todayDate,
            reducedResponse: reducedResponse,
            skipBabyMovement: skipBabyMovement,
            includeAnalysis: includeAnalysis
        ))
    }

    public func dailySleep(on date: CalendarDate) async throws -> DailySleepDTO {
        try await send(.dailySleep(on: date))
    }

    public func sleepSummaries(from: CalendarDate, to: CalendarDate) async throws -> [DailySleepDTO] {
        try await send(.sleepSummaries(from: from, to: to))
    }

    public func profileSettings() async throws -> UserSettingsDTO {
        try await send(.profileSettings)
    }

    public func hydration(from: CalendarDate, to: CalendarDate) async throws -> [UserDailyHydrationDTO] {
        try await send(.hydration(from: from, to: to))
    }

    public func steps(from: CalendarDate, to: CalendarDate) async throws -> [StepsDailyStatDTO] {
        try await send(.steps(from: from, to: to))
    }

    public func stress(from: CalendarDate, to: CalendarDate) async throws -> [MultiValueWellnessChartItemDTO] {
        try await send(.stress(from: from, to: to))
    }

    public func dailySummary(on date: CalendarDate) async throws -> UserDailySummaryDto {
        try await send(.dailySummary(on: date))
    }

    public func dailySummaries(from: CalendarDate, to: CalendarDate) async throws -> ApiDocumentListUserDailySummaryV2DTO {
        try await send(.dailySummaries(from: from, to: to))
    }

    public func weights(from: CalendarDate, to: CalendarDate) async throws -> [DateWeightDTO] {
        try await send(.weights(from: from, to: to))
    }

    public func weightRange(from: CalendarDate, to: CalendarDate, includeAll: Bool? = nil) async throws -> WeightRangeDTO {
        try await send(.weightRange(from: from, to: to, includeAll: includeAll))
    }

    public func bodyBatteryReports(from: CalendarDate, to: CalendarDate, chunks: Int? = nil) async throws -> [BodyBatteryDailyReportDTO] {
        try await send(.bodyBatteryReports(from: from, to: to, chunks: chunks))
    }

    public func spo2Acclimation(on date: CalendarDate) async throws -> DailySpO2AndAcclimationDTO {
        try await send(.spo2Acclimation(on: date))
    }

    public func dailyHeartRate(on date: CalendarDate) async throws -> DailyHeartRateDTO {
        try await send(.dailyHeartRate(on: date))
    }

    public func raw(_ path: String, query: [URLQueryItem] = []) async throws -> JSONValue {
        try await send(.raw(path, query: query))
    }
}
