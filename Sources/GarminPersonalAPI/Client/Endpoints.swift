import Foundation

extension Endpoint where Response == [SimpleActivityTypeDTO] {
    public static var activityTypes: Self {
        Self(path: "/activity-service/activity/activityTypes/simple")
    }
}

extension Endpoint where Response == ActivitySummaryDTO {
    public static func activity(id: Int) -> Self {
        Self(path: "/activity-service/activity/\(id)")
    }
}

extension Endpoint where Response == [ActivityWorkoutDTO] {
    public static func activityWorkouts(id: Int) -> Self {
        Self(path: "/activity-service/activity/\(id)/workouts")
    }
}

extension Endpoint where Response == [SummarizedActivityDTO] {
    public static func searchActivities(_ query: ActivitySearchQuery) -> Self {
        Self(path: "/activitylist-service/activities/search/activities", query: query.queryItems)
    }
}

extension Endpoint where Response == Data {
    public static func activityFile(id: Int) -> Self {
        Self(path: "/download-service/files/activity/\(id)", accept: "application/x-zip-compressed, application/octet-stream, */*") { raw in
            raw.data
        }
    }
}

extension Endpoint where Response == [WellnessActivitySummaryDTO] {
    public static func wellnessActivitySummaries(from: CalendarDate, to: CalendarDate) -> Self {
        Self(path: "/wellnessactivity-service/activity/summary/range/\(from)/\(to)")
    }
}

extension Endpoint where Response == [HeartRateZonesDTO] {
    public static func heartRateZones(generateDefaults: Bool? = nil) -> Self {
        var query = QueryBuilder()
        query.add("generateDefaults", generateDefaults)
        return Self(path: "/biometric-service/heartRateZones/v2", query: query.items)
    }
}

extension Endpoint where Response == FitnessAgeDTO? {
    public static func fitnessAge(on date: CalendarDate, fullHistoryScan: Bool? = nil) -> Self {
        var query = QueryBuilder()
        query.add("fullHistoryScan", fullHistoryScan)
        return Self(path: "/fitnessage-service/fitnessage/v2/\(date)", query: query.items) { raw in
            guard !raw.isEmpty else {
                return nil
            }
            if let single = try? JSONDecoder().decode(FitnessAgeDTO.self, from: raw.data) {
                return single
            }
            do {
                return try JSONDecoder().decode([FitnessAgeDTO].self, from: raw.data).first
            } catch {
                throw GarminAPIError.decoding(underlying: error, body: GarminPersonalAPIClient.truncatedBody(raw.data))
            }
        }
    }
}

extension Endpoint where Response == UserGoalsRangeDTO {
    public static func weightGoals(from: CalendarDate, to: CalendarDate) -> Self {
        Self(path: "/goal-service/goal/user/effective/weightgoal/\(from)/\(to)")
    }
}

extension Endpoint where Response == HrvChartDTO? {
    public static func hrv(on date: CalendarDate) -> Self {
        Self(path: "/hrv-service/hrv/\(date)")
    }
}

extension Endpoint where Response == HrvDailySummaryDTO? {
    public static func hrvDaily(from: CalendarDate, to: CalendarDate) -> Self {
        Self(path: "/hrv-service/hrv/daily/\(from)/\(to)")
    }
}

extension Endpoint where Response == [MaxMetDTO] {
    public static func maxMet(from: CalendarDate, to: CalendarDate, sports: [String]? = nil) -> Self {
        var query = QueryBuilder()
        query.add("sport", sports)
        return Self(path: "/metrics-service/metrics/maxmet/daily/\(from)/\(to)", query: query.items)
    }
}

extension Endpoint where Response == DailyNutritionSummaryDTO {
    public static func foodLogs(
        on date: CalendarDate,
        includeGoals: Bool? = nil,
        includeNutrition: Bool? = nil,
        includeMedia: Bool? = nil,
        mealId: Int? = nil
    ) -> Self {
        var query = QueryBuilder()
        query.add("includeGoals", includeGoals)
        query.add("includeNutrition", includeNutrition)
        query.add("includeMedia", includeMedia)
        query.add("mealId", mealId)
        return Self(path: "/nutrition-service/food/logs/\(date)", query: query.items)
    }
}

extension Endpoint where Response == MenstrualCycleSummaryDTO? {
    public static func menstrualCycleSummary(on date: CalendarDate) -> Self {
        Self(path: "/periodichealth-service/menstrualcycle/summary/\(date)")
    }
}

extension Endpoint where Response == DetailedMenstrualCycleDayDTO? {
    public static func menstrualCycleDayView(
        on date: CalendarDate,
        todayDate: CalendarDate? = nil,
        reducedResponse: Bool? = nil,
        skipBabyMovement: Bool? = nil,
        includeAnalysis: Bool? = nil
    ) -> Self {
        var query = QueryBuilder()
        query.add("todayDate", todayDate)
        query.add("reducedResponse", reducedResponse)
        query.add("skipbm", skipBabyMovement)
        query.add("includeAnalysis", includeAnalysis)
        return Self(path: "/periodichealth-service/menstrualcycle/dayview/\(date)", query: query.items)
    }
}

extension Endpoint where Response == DailySleepDTO {
    public static func dailySleep(on date: CalendarDate) -> Self {
        var query = QueryBuilder()
        query.add("date", date)
        return Self(path: "/sleep-service/sleep/dailySleep", query: query.items)
    }
}

extension Endpoint where Response == [DailySleepDTO] {
    public static func sleepSummaries(from: CalendarDate, to: CalendarDate) -> Self {
        var query = QueryBuilder()
        query.add("startDate", from)
        query.add("endDate", to)
        return Self(path: "/sleep-service/sleep/dailySleepSummariesByDate", query: query.items)
    }
}

extension Endpoint where Response == UserSettingsDTO {
    public static var profileSettings: Self {
        Self(path: "/userprofile-service/userprofile/settings")
    }
}

extension Endpoint where Response == [UserDailyHydrationDTO] {
    public static func hydration(from: CalendarDate, to: CalendarDate) -> Self {
        Self(path: "/usersummary-service/stats/hydration/daily/\(from)/\(to)")
    }
}

extension Endpoint where Response == [StepsDailyStatDTO] {
    public static func steps(from: CalendarDate, to: CalendarDate) -> Self {
        Self(path: "/usersummary-service/stats/steps/daily/\(from)/\(to)")
    }
}

extension Endpoint where Response == [MultiValueWellnessChartItemDTO] {
    public static func stress(from: CalendarDate, to: CalendarDate) -> Self {
        Self(path: "/usersummary-service/stats/stress/daily/\(from)/\(to)")
    }
}

extension Endpoint where Response == UserDailySummaryDto {
    public static func dailySummary(on date: CalendarDate) -> Self {
        var query = QueryBuilder()
        query.add("calendarDate", date)
        return Self(path: "/usersummary-service/usersummary/daily", query: query.items)
    }
}

extension Endpoint where Response == ApiDocumentListUserDailySummaryV2DTO {
    public static func dailySummaries(from: CalendarDate, to: CalendarDate) -> Self {
        var query = QueryBuilder()
        query.add("startDate", from)
        query.add("endDate", to)
        return Self(path: "/usersummary-service/v2/dailysummaries", query: query.items)
    }
}

extension Endpoint where Response == [DateWeightDTO] {
    public static func weights(from: CalendarDate, to: CalendarDate) -> Self {
        Self(path: "/weight-service/weight/all/\(from)/\(to)")
    }
}

extension Endpoint where Response == WeightRangeDTO {
    public static func weightRange(from: CalendarDate, to: CalendarDate, includeAll: Bool? = nil) -> Self {
        var query = QueryBuilder()
        query.add("includeAll", includeAll)
        return Self(path: "/weight-service/weight/range/\(from)/\(to)", query: query.items)
    }
}

extension Endpoint where Response == [BodyBatteryDailyReportDTO] {
    public static func bodyBatteryReports(from: CalendarDate, to: CalendarDate, chunks: Int? = nil) -> Self {
        var query = QueryBuilder()
        query.add("startDate", from)
        query.add("endDate", to)
        query.add("chunks", chunks)
        return Self(path: "/wellness-service/wellness/bodyBattery/reports/daily", query: query.items)
    }
}

extension Endpoint where Response == DailySpO2AndAcclimationDTO {
    public static func spo2Acclimation(on date: CalendarDate) -> Self {
        Self(path: "/wellness-service/wellness/daily/spo2acclimation/\(date)")
    }
}

extension Endpoint where Response == DailyHeartRateDTO {
    public static func dailyHeartRate(on date: CalendarDate) -> Self {
        var query = QueryBuilder()
        query.add("date", date)
        return Self(path: "/wellness-service/wellness/dailyHeartRate", query: query.items)
    }
}

extension Endpoint where Response == JSONValue {
    public static func raw(_ path: String, query: [URLQueryItem] = []) -> Self {
        Self(path: path.hasPrefix("/") ? path : "/" + path, query: query) { raw in
            if raw.isEmpty {
                return .null
            }
            do {
                return try JSONDecoder().decode(JSONValue.self, from: raw.data)
            } catch {
                throw GarminAPIError.decoding(underlying: error, body: GarminPersonalAPIClient.truncatedBody(raw.data))
            }
        }
    }
}
