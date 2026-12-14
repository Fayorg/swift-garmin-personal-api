import Foundation
import Testing
@testable import GarminPersonalAPI

private let from = CalendarDate("2026-01-01")!
private let to = CalendarDate("2026-01-28")!
private let day = CalendarDate("2026-01-15")!

struct EndpointCase: Sendable, CustomTestStringConvertible {
    let name: String
    let pathAndQuery: String
    let expected: String

    init<Response: Sendable>(_ name: String, _ endpoint: Endpoint<Response>, _ expected: String) {
        self.name = name
        self.pathAndQuery = endpoint.pathAndQuery
        self.expected = expected
    }

    var testDescription: String {
        name
    }
}

private func fullActivitySearch() -> ActivitySearchQuery {
    var query = ActivitySearchQuery(start: 0, limit: 99, startDate: from, endDate: to, activityType: "strength_training", sortBy: "startLocal", sortOrder: "asc", excludeChildren: true)
    query.excludedActivitySubType = ["a", "b"]
    query.decoDive = false
    query.upperLatitude = 46.5
    return query
}

let allEndpointCases: [EndpointCase] = [
    EndpointCase("activityTypes", .activityTypes, "/activity-service/activity/activityTypes/simple"),
    EndpointCase("activity", .activity(id: 12_345_678_901), "/activity-service/activity/12345678901"),
    EndpointCase("activityWorkouts", .activityWorkouts(id: 42), "/activity-service/activity/42/workouts"),
    EndpointCase("searchActivities", .searchActivities(ActivitySearchQuery()), "/activitylist-service/activities/search/activities"),
    EndpointCase(
        "searchActivitiesFull",
        .searchActivities(fullActivitySearch()),
        "/activitylist-service/activities/search/activities?start=0&limit=99&sortOrder=asc&excludeChildren=true&sortBy=startLocal&activityType=strength_training&startDate=2026-01-01&endDate=2026-01-28&upperLatitude=46.5&decoDive=false&excludedActivitySubType=a&excludedActivitySubType=b"
    ),
    EndpointCase("activityFile", .activityFile(id: 7), "/download-service/files/activity/7"),
    EndpointCase("wellnessActivitySummaries", .wellnessActivitySummaries(from: from, to: to), "/wellnessactivity-service/activity/summary/range/2026-01-01/2026-01-28"),
    EndpointCase("heartRateZones", .heartRateZones(), "/biometric-service/heartRateZones/v2"),
    EndpointCase("heartRateZonesDefaults", .heartRateZones(generateDefaults: false), "/biometric-service/heartRateZones/v2?generateDefaults=false"),
    EndpointCase("fitnessAge", .fitnessAge(on: day, fullHistoryScan: true), "/fitnessage-service/fitnessage/v2/2026-01-15?fullHistoryScan=true"),
    EndpointCase("weightGoals", .weightGoals(from: from, to: to), "/goal-service/goal/user/effective/weightgoal/2026-01-01/2026-01-28"),
    EndpointCase("hrv", .hrv(on: day), "/hrv-service/hrv/2026-01-15"),
    EndpointCase("hrvDaily", .hrvDaily(from: from, to: to), "/hrv-service/hrv/daily/2026-01-01/2026-01-28"),
    EndpointCase("maxMet", .maxMet(from: from, to: to, sports: ["RUNNING", "CYCLING"]), "/metrics-service/metrics/maxmet/daily/2026-01-01/2026-01-28?sport=RUNNING&sport=CYCLING"),
    EndpointCase(
        "foodLogs",
        .foodLogs(on: day, includeGoals: true, includeNutrition: true, includeMedia: false, mealId: 3),
        "/nutrition-service/food/logs/2026-01-15?includeGoals=true&includeNutrition=true&includeMedia=false&mealId=3"
    ),
    EndpointCase("menstrualCycleSummary", .menstrualCycleSummary(on: day), "/periodichealth-service/menstrualcycle/summary/2026-01-15"),
    EndpointCase(
        "menstrualCycleDayView",
        .menstrualCycleDayView(on: day, todayDate: to, reducedResponse: true, skipBabyMovement: true, includeAnalysis: false),
        "/periodichealth-service/menstrualcycle/dayview/2026-01-15?todayDate=2026-01-28&reducedResponse=true&skipbm=true&includeAnalysis=false"
    ),
    EndpointCase("dailySleep", .dailySleep(on: day), "/sleep-service/sleep/dailySleep?date=2026-01-15"),
    EndpointCase("sleepSummaries", .sleepSummaries(from: from, to: to), "/sleep-service/sleep/dailySleepSummariesByDate?startDate=2026-01-01&endDate=2026-01-28"),
    EndpointCase("profileSettings", .profileSettings, "/userprofile-service/userprofile/settings"),
    EndpointCase("hydration", .hydration(from: from, to: to), "/usersummary-service/stats/hydration/daily/2026-01-01/2026-01-28"),
    EndpointCase("steps", .steps(from: from, to: to), "/usersummary-service/stats/steps/daily/2026-01-01/2026-01-28"),
    EndpointCase("stress", .stress(from: from, to: to), "/usersummary-service/stats/stress/daily/2026-01-01/2026-01-28"),
    EndpointCase("dailySummary", .dailySummary(on: day), "/usersummary-service/usersummary/daily?calendarDate=2026-01-15"),
    EndpointCase("dailySummaries", .dailySummaries(from: from, to: to), "/usersummary-service/v2/dailysummaries?startDate=2026-01-01&endDate=2026-01-28"),
    EndpointCase("weights", .weights(from: from, to: to), "/weight-service/weight/all/2026-01-01/2026-01-28"),
    EndpointCase("weightRange", .weightRange(from: from, to: to, includeAll: true), "/weight-service/weight/range/2026-01-01/2026-01-28?includeAll=true"),
    EndpointCase(
        "bodyBatteryReports",
        .bodyBatteryReports(from: from, to: to, chunks: 2),
        "/wellness-service/wellness/bodyBattery/reports/daily?startDate=2026-01-01&endDate=2026-01-28&chunks=2"
    ),
    EndpointCase("spo2Acclimation", .spo2Acclimation(on: day), "/wellness-service/wellness/daily/spo2acclimation/2026-01-15"),
    EndpointCase("dailyHeartRate", .dailyHeartRate(on: day), "/wellness-service/wellness/dailyHeartRate?date=2026-01-15"),
]

@Suite struct EndpointTests {
    @Test(arguments: allEndpointCases)
    func pathAndQuery(_ endpointCase: EndpointCase) {
        #expect(endpointCase.pathAndQuery == endpointCase.expected)
    }

    @Test func everySpecPathIsCovered() throws {
        let covered = Set(allEndpointCases.map { normalize($0.expected) })
        let specPaths: Set<String> = [
            "/activity-service/activity/activityTypes/simple",
            "/activity-service/activity/{}",
            "/activity-service/activity/{}/workouts",
            "/activitylist-service/activities/search/activities",
            "/biometric-service/heartRateZones/v2",
            "/download-service/files/activity/{}",
            "/fitnessage-service/fitnessage/v2/{}",
            "/goal-service/goal/user/effective/weightgoal/{}/{}",
            "/hrv-service/hrv/{}",
            "/hrv-service/hrv/daily/{}/{}",
            "/metrics-service/metrics/maxmet/daily/{}/{}",
            "/nutrition-service/food/logs/{}",
            "/periodichealth-service/menstrualcycle/summary/{}",
            "/periodichealth-service/menstrualcycle/dayview/{}",
            "/sleep-service/sleep/dailySleep",
            "/sleep-service/sleep/dailySleepSummariesByDate",
            "/userprofile-service/userprofile/settings",
            "/usersummary-service/stats/hydration/daily/{}/{}",
            "/usersummary-service/stats/steps/daily/{}/{}",
            "/usersummary-service/stats/stress/daily/{}/{}",
            "/usersummary-service/usersummary/daily",
            "/usersummary-service/v2/dailysummaries",
            "/weight-service/weight/all/{}/{}",
            "/weight-service/weight/range/{}/{}",
            "/wellness-service/wellness/bodyBattery/reports/daily",
            "/wellness-service/wellness/daily/spo2acclimation/{}",
            "/wellness-service/wellness/dailyHeartRate",
            "/wellnessactivity-service/activity/summary/range/{}/{}",
        ]
        #expect(specPaths.count == 28)
        #expect(specPaths.subtracting(covered).isEmpty, "Missing: \(specPaths.subtracting(covered).sorted())")
    }

    private func normalize(_ pathAndQuery: String) -> String {
        let path = pathAndQuery.split(separator: "?").first.map(String.init) ?? pathAndQuery
        return path.split(separator: "/", omittingEmptySubsequences: false).map { segment -> String in
            let text = String(segment)
            if Int(text) != nil || CalendarDate(text) != nil {
                return "{}"
            }
            return text
        }.joined(separator: "/")
    }

    @Test func requestUsesBaseURLAndHeaders() async throws {
        let clock = VirtualClock()
        let transport = tokenThenData(clock: clock) { _ in .json("[]") }
        let client = makeClient(clock: clock, transport: transport)

        _ = try await client.sleepSummaries(from: from, to: to)

        let request = try #require(transport.requests.last)
        #expect(request.httpMethod == "GET")
        #expect(request.url?.absoluteString == "https://personal.connectapi.garmin.com/sleep-service/sleep/dailySleepSummariesByDate?startDate=2026-01-01&endDate=2026-01-28")
        #expect(request.value(forHTTPHeaderField: "Accept") == "application/json")
        #expect(request.value(forHTTPHeaderField: "User-Agent")?.hasPrefix("swift-garmin-personal-api/") == true)
    }

    @Test func customBaseURLIsUsed() throws {
        let url = try GarminPersonalAPIClient.makeURL(
            baseURL: GarminPersonalAPIClient.Configuration.chinaBaseURL,
            path: "/hrv-service/hrv/2026-01-15",
            query: []
        )
        #expect(url.absoluteString == "https://personal.connectapi.garmin.cn/hrv-service/hrv/2026-01-15")
    }

    @Test func noContentDecodesToNil() async throws {
        let clock = VirtualClock()
        let transport = tokenThenData(clock: clock) { _ in StubResponse(status: 204) }
        let client = makeClient(clock: clock, transport: transport)

        #expect(try await client.hrv(on: day) == nil)
        #expect(try await client.hrvDaily(from: from, to: to) == nil)
        #expect(try await client.steps(from: from, to: to).isEmpty)
    }

    @Test func womensHealthNoContentDecodesToNil() async throws {
        let clock = VirtualClock()
        let transport = tokenThenData(clock: clock) { _ in StubResponse(status: 204) }
        let client = makeClient(clock: clock, transport: transport)

        #expect(try await client.menstrualCycleSummary(on: day) == nil)
        #expect(try await client.menstrualCycleDayView(on: day) == nil)
        #expect(try await client.fitnessAge(on: day) == nil)
    }

    @Test(arguments: [
        #"{"chronologicalAge": 30, "fitnessAge": 27.5, "components": {"rhr": {"value": 52}}}"#,
        #"[{"chronologicalAge": 30, "fitnessAge": 27.5, "components": {"rhr": {"value": 52}}}]"#,
    ])
    func fitnessAgeAcceptsObjectOrArray(_ body: String) async throws {
        let clock = VirtualClock()
        let transport = tokenThenData(clock: clock) { _ in .json(body) }
        let client = makeClient(clock: clock, transport: transport)

        let age = try #require(try await client.fitnessAge(on: day))
        #expect(age.chronologicalAge == 30)
        #expect(age.fitnessAge == 27.5)
        #expect(age.components?["rhr"]?.value == 52)
    }

    @Test func sleepTimestampsAreEpochMilliseconds() throws {
        let json = #"{"calendarDate": "2026-12-14", "retro": false, "sleepStartTimestampGMT": 1765666800000, "sleepEndTimestampLocal": "1765697400000"}"#
        let sleep = try JSONDecoder().decode(DailySleepDTO.self, from: Data(json.utf8))
        #expect(sleep.sleepStartTimestampGMT == 1_765_666_800_000)
        #expect(sleep.sleepEndTimestampLocal == 1_765_697_400_000)
        #expect(sleep.retro == false)
    }

    @Test func rawResponseKeepsBodyStatusAndHeaders() async throws {
        let clock = VirtualClock()
        let transport = tokenThenData(clock: clock) { _ in
            StubResponse(status: 200, body: Data(#"[{"calendarDate":"2026-01-15","totalSteps":1234}]"#.utf8), headers: ["X-Test": "yes"])
        }
        let client = makeClient(clock: clock, transport: transport)

        let raw = try await client.sendRaw(.steps(from: from, to: to))

        #expect(raw.status == 200)
        #expect(raw.header("x-test") == "yes")
        #expect(raw.fetchedAt == clock.now)
        #expect(raw.bodyText?.contains("totalSteps") == true)
        let typed = try Endpoint<[StepsDailyStatDTO]>.steps(from: from, to: to).decode(raw)
        #expect(typed.first?.totalSteps == 1234)
    }

    @Test func activityFileReturnsBytes() async throws {
        let clock = VirtualClock()
        let zip = Data([0x50, 0x4B, 0x03, 0x04, 0x00])
        let transport = tokenThenData(clock: clock) { _ in StubResponse(status: 200, body: zip, headers: ["Content-Type": "application/x-zip-compressed"]) }
        let client = makeClient(clock: clock, transport: transport)

        #expect(try await client.downloadActivityFile(id: 1) == zip)
    }

    @Test func invalidJSONThrowsDecodingWithBody() async throws {
        let clock = VirtualClock()
        let transport = tokenThenData(clock: clock) { _ in .json("not json") }
        let client = makeClient(clock: clock, transport: transport)

        await #expect {
            try await client.steps(from: from, to: to)
        } throws: { error in
            if case GarminAPIError.decoding(_, let body) = error { return body == "not json" }
            return false
        }
    }

    @Test func paginatorWalksAllPages() async throws {
        let clock = VirtualClock()
        let transport = tokenThenData(clock: clock) { request in
            let items = URLComponents(url: request.url!, resolvingAgainstBaseURL: false)?.queryItems ?? []
            let start = Int(items.first { $0.name == "start" }?.value ?? "0") ?? 0
            let count = start == 0 ? 2 : (start == 2 ? 2 : 1)
            let page = (0..<count).map { #"{"activityId":\#(start + $0)}"# }.joined(separator: ",")
            return .json("[\(page)]")
        }
        let client = makeClient(clock: clock, transport: transport)

        var ids: [Int] = []
        for try await activity in client.allActivities(from: from, to: to, pageSize: 2) {
            ids.append(activity.activityId ?? -1)
        }

        #expect(ids == [0, 1, 2, 3, 4])
        let searches = transport.requests(toPathContaining: "search/activities")
        #expect(searches.count == 3)
        #expect(searches.first?.url?.query?.contains("sortOrder=asc") == true)
    }
}
