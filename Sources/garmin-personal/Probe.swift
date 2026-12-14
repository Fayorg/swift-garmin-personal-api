import Foundation
import GarminPersonalAPI

struct ProbeResult {
    var name: String
    var status: String = "-"
    var bytes: Int = 0
    var milliseconds: Int = 0
    var decode: String = "-"
    var lost: [String] = []
    var retyped: [String] = []
    var note: String?
}

struct Probe {
    let arguments: Arguments
    let metrics = Locked([RequestMetrics]())
    let verbose: Bool
    let date: CalendarDate
    let days: Int
    let historyYears: Int
    let interval: TimeInterval
    let client: GarminPersonalAPIClient

    init(arguments: Arguments) throws {
        self.arguments = arguments
        verbose = arguments.flag("--verbose")
        date = try arguments.date("--date", default: CalendarDate.today())
        days = try arguments.int("--days", default: 7)
        historyYears = try arguments.int("--history-years", default: 10)
        interval = try arguments.double("--interval", default: 1)
        let metrics = metrics
        client = GarminPersonalAPIClient(
            apiKeyProvider: arguments.keyProvider(),
            configuration: arguments.configuration(minRequestInterval: interval, metricsHandler: { metric in
                metrics.withValue { $0.append(metric) }
            }),
            tokenStore: arguments.tokenStore()
        )
    }

    var from: CalendarDate {
        date.adding(days: -(days - 1))
    }

    func run() async throws {
        Console.out("Garmin Personal API probe (swift-garmin-personal-api \(GarminPersonalAPIClient.version))")
        Console.out("Base URL: \(client.configuration.baseURL.absoluteString)")
        let token = try await client.accessToken()
        Console.out("Token: OK, expires \(ISO8601DateFormatter().string(from: token.expiresAt)) (in \(Console.duration(token.remainingLifetime())))")
        Console.out("Window: \(from) … \(date) (\(days) days), min interval \(interval)s")
        Console.out()

        let yearAgo = date.adding(days: -365)
        var recentActivities: [SummarizedActivityDTO] = []
        do {
            var query = ActivitySearchQuery(start: 0, limit: 99, startDate: yearAgo, endDate: date)
            query.sortOrder = "desc"
            recentActivities = try await client.searchActivities(query)
        } catch {
            Console.out("Activity search for the last year failed: \(describe(error))")
        }
        let strength = recentActivities.filter { $0.activityType?.typeKey?.contains("strength") == true }
        let sampleActivityId = (strength.first ?? recentActivities.first)?.activityId

        var results: [ProbeResult] = []
        results.append(await check("activityTypes", .activityTypes))
        var searchQuery = ActivitySearchQuery(start: 0, limit: 20, startDate: from, endDate: date)
        searchQuery.sortOrder = "desc"
        results.append(await check("searchActivities", .searchActivities(searchQuery)))
        if let id = sampleActivityId {
            results.append(await check("activity", .activity(id: id)))
            results.append(await check("activityWorkouts", .activityWorkouts(id: id)))
            results.append(await checkFile("activityFile", .activityFile(id: id)))
        } else {
            for name in ["activity", "activityWorkouts", "activityFile"] {
                results.append(ProbeResult(name: name, note: "skipped: no activity in the last 365 days"))
            }
        }
        results.append(await check("wellnessActivitySummaries", .wellnessActivitySummaries(from: from, to: date)))
        results.append(await check("heartRateZones", .heartRateZones()))
        results.append(await check("fitnessAge", .fitnessAge(on: date)))
        results.append(await check("weightGoals", .weightGoals(from: from, to: date)))
        results.append(await check("hrv", .hrv(on: date)))
        results.append(await check("hrvDaily", .hrvDaily(from: from, to: date)))
        results.append(await check("maxMet", .maxMet(from: from, to: date)))
        results.append(await check("foodLogs", .foodLogs(on: date, includeGoals: true, includeNutrition: true)))
        results.append(await check("menstrualCycleSummary", .menstrualCycleSummary(on: date)))
        results.append(await check("menstrualCycleDayView", .menstrualCycleDayView(on: date)))
        results.append(await check("dailySleep", .dailySleep(on: date)))
        results.append(await check("sleepSummaries", .sleepSummaries(from: from, to: date)))
        results.append(await check("profileSettings", .profileSettings))
        results.append(await check("hydration", .hydration(from: from, to: date)))
        results.append(await check("steps", .steps(from: from, to: date)))
        results.append(await check("stress", .stress(from: from, to: date)))
        results.append(await check("dailySummary", .dailySummary(on: date)))
        results.append(await check("dailySummaries", .dailySummaries(from: from, to: date)))
        results.append(await check("weights", .weights(from: from, to: date)))
        results.append(await check("weightRange", .weightRange(from: from, to: date, includeAll: true)))
        results.append(await check("bodyBatteryReports", .bodyBatteryReports(from: from, to: date)))
        results.append(await check("spo2Acclimation", .spo2Acclimation(on: date)))
        results.append(await check("dailyHeartRate", .dailyHeartRate(on: date)))
        printResults(results)

        var maxSpans: [String: Int] = [:]
        if !arguments.flag("--no-ranges") {
            maxSpans = await probeRanges()
        }

        var weightValues: [Double] = []
        if !arguments.flag("--no-history") {
            weightValues = await probeHistory(maxSpans: maxSpans)
        }

        await printFacts(recentActivities: recentActivities, strength: strength, weightValues: weightValues)
        printRateLimits()
    }

    func check<Response: Sendable & Encodable>(_ name: String, _ endpoint: Endpoint<Response>) async -> ProbeResult {
        var result = ProbeResult(name: name)
        let before = metrics.current.count
        do {
            let raw = try await client.sendRaw(endpoint)
            fill(&result, path: endpoint.path, after: before)
            do {
                let typed = try endpoint.decode(raw)
                result.decode = "ok"
                if !raw.isEmpty, let rawJSON = try? JSONValue(data: raw.data) {
                    let typedJSON = try JSONValue(data: JSONEncoder().encode(typed))
                    var lost = Set<String>()
                    var retyped = Set<String>()
                    diff(raw: rawJSON, typed: typedJSON, path: "$", lost: &lost, retyped: &retyped)
                    result.lost = lost.sorted()
                    result.retyped = retyped.sorted()
                } else if raw.isEmpty {
                    result.note = "empty body"
                }
            } catch {
                result.decode = "FAILED"
                result.note = describe(error)
            }
        } catch {
            fill(&result, path: endpoint.path, after: before)
            result.note = describe(error)
        }
        return result
    }

    func checkFile(_ name: String, _ endpoint: Endpoint<Data>) async -> ProbeResult {
        var result = ProbeResult(name: name)
        let before = metrics.current.count
        do {
            let raw = try await client.sendRaw(endpoint)
            fill(&result, path: endpoint.path, after: before)
            let isZip = raw.data.starts(with: [0x50, 0x4B])
            result.decode = isZip ? "zip" : "not zip"
            result.note = "content-type: \(raw.header("content-type") ?? "?")"
        } catch {
            fill(&result, path: endpoint.path, after: before)
            result.note = describe(error)
        }
        return result
    }

    func fill(_ result: inout ProbeResult, path: String, after index: Int) {
        let recorded = metrics.current.dropFirst(index).filter { $0.path == path }
        guard let last = recorded.last else {
            return
        }
        result.status = last.status.map(String.init) ?? "net"
        if recorded.count > 1 {
            result.status += " (\(recorded.count) tries)"
        }
        result.bytes = last.bytes
        result.milliseconds = Int((last.duration * 1000).rounded())
    }

    func diff(raw: JSONValue, typed: JSONValue?, path: String, lost: inout Set<String>, retyped: inout Set<String>) {
        switch raw {
        case .object(let object):
            let typedObject = typed?.objectValue ?? [:]
            for (key, value) in object where !value.isNull {
                let childPath = path + "." + key
                guard let typedValue = typedObject[key] else {
                    lost.insert(childPath)
                    continue
                }
                diff(raw: value, typed: typedValue, path: childPath, lost: &lost, retyped: &retyped)
            }
        case .array(let array):
            let typedArray = typed?.arrayValue ?? []
            for (index, value) in array.enumerated() where !value.isNull {
                if index < typedArray.count {
                    diff(raw: value, typed: typedArray[index], path: path + "[]", lost: &lost, retyped: &retyped)
                } else {
                    lost.insert(path + "[]")
                }
            }
        case .number:
            if case .string = typed {
                retyped.insert(path + " (number→String)")
            }
        case .string:
            if case .number = typed {
                retyped.insert(path + " (string→number)")
            }
        case .bool:
            if case .string = typed {
                retyped.insert(path + " (bool→String)")
            }
        case .null:
            break
        }
    }

    func printResults(_ results: [ProbeResult]) {
        Console.out("ENDPOINTS")
        Console.out(Console.pad("endpoint", 27) + Console.pad("status", 16) + Console.padLeft("bytes", 9) + Console.padLeft("ms", 7) + "  " + Console.pad("decode", 8) + "lost  retyped")
        for result in results {
            var line = Console.pad(result.name, 27) + Console.pad(result.status, 16)
            line += Console.padLeft(String(result.bytes), 9) + Console.padLeft(String(result.milliseconds), 7) + "  "
            line += Console.pad(result.decode, 8) + Console.padLeft(String(result.lost.count), 4) + Console.padLeft(String(result.retyped.count), 9)
            Console.out(line)
            if let note = result.note {
                Console.out("    note: \(note)")
            }
            let limit = verbose ? Int.max : 5
            for path in result.lost.prefix(limit) {
                Console.out("    lost: \(path)")
            }
            if result.lost.count > limit {
                Console.out("    lost: … \(result.lost.count - limit) more (use --verbose)")
            }
            for path in result.retyped.prefix(limit) {
                Console.out("    retyped: \(path)")
            }
            if result.retyped.count > limit {
                Console.out("    retyped: … \(result.retyped.count - limit) more (use --verbose)")
            }
        }
        Console.out()
    }

    typealias RangeCall = @Sendable (CalendarDate, CalendarDate) async throws -> RawResponse

    var rangeEndpoints: [(String, RangeCall)] {
        let client = client
        return [
            ("sleepSummaries", { try await client.sendRaw(.sleepSummaries(from: $0, to: $1)) }),
            ("dailySummaries", { try await client.sendRaw(.dailySummaries(from: $0, to: $1)) }),
            ("steps", { try await client.sendRaw(.steps(from: $0, to: $1)) }),
            ("stress", { try await client.sendRaw(.stress(from: $0, to: $1)) }),
            ("hydration", { try await client.sendRaw(.hydration(from: $0, to: $1)) }),
            ("weights", { try await client.sendRaw(.weights(from: $0, to: $1)) }),
            ("weightRange", { try await client.sendRaw(.weightRange(from: $0, to: $1, includeAll: true)) }),
            ("hrvDaily", { try await client.sendRaw(.hrvDaily(from: $0, to: $1)) }),
            ("maxMet", { try await client.sendRaw(.maxMet(from: $0, to: $1)) }),
            ("bodyBatteryReports", { try await client.sendRaw(.bodyBatteryReports(from: $0, to: $1)) }),
            ("wellnessActivitySummaries", { try await client.sendRaw(.wellnessActivitySummaries(from: $0, to: $1)) }),
            ("weightGoals", { try await client.sendRaw(.weightGoals(from: $0, to: $1)) }),
        ]
    }

    func probeRanges() async -> [String: Int] {
        let spans = [7, 31, 92, 183, 366]
        Console.out("MAX DATE RANGE PER REQUEST (days → status/bytes)")
        var header = Console.pad("endpoint", 27)
        for span in spans {
            header += Console.padLeft(String(span), 14)
        }
        Console.out(header)
        var maxSpans: [String: Int] = [:]
        for (name, call) in rangeEndpoints {
            var line = Console.pad(name, 27)
            for span in spans {
                do {
                    let raw = try await call(date.adding(days: -(span - 1)), date)
                    line += Console.padLeft("\(raw.status)/\(raw.data.count)", 14)
                    maxSpans[name] = span
                } catch {
                    let status = (error as? GarminAPIError)?.statusCode.map(String.init) ?? "err"
                    line += Console.padLeft(status, 14)
                    break
                }
            }
            Console.out(line)
        }
        Console.out()
        return maxSpans
    }

    func probeHistory(maxSpans: [String: Int]) async -> [Double] {
        Console.out("HISTORY DEPTH (walks back until 6 empty chunks in a row or \(historyYears) years)")
        let limit = date.adding(days: -365 * historyYears)
        let client = client
        var weightValues: [Double] = []

        let sleep = await walkBack(name: "sleepSummaries", span: min(maxSpans["sleepSummaries"] ?? 28, 366), limit: limit) { from, to in
            let rows = try await client.sleepSummaries(from: from, to: to)
            return rows.filter { ($0.sleepTimeSeconds ?? 0) > 0 }.compactMap { $0.calendarDate.flatMap { CalendarDate($0) } }
        }
        let summaries = await walkBack(name: "dailySummaries", span: min(maxSpans["dailySummaries"] ?? 28, 366), limit: limit) { from, to in
            let document = try await client.dailySummaries(from: from, to: to)
            return (document.data ?? [])
                .filter { $0.includesWellnessData == true || ($0.movement?.steps?.value ?? 0) > 0 }
                .compactMap { $0.calendarDate.flatMap { CalendarDate($0) } }
        }
        let collected = Locked([Double]())
        let weights = await walkBack(name: "weights", span: min(maxSpans["weights"] ?? 28, 366), limit: limit) { from, to in
            let rows = try await client.weights(from: from, to: to)
            collected.withValue { $0.append(contentsOf: rows.compactMap(\.weight)) }
            return rows.compactMap { row in
                row.calendarDate.flatMap { CalendarDate($0) } ?? row.date.map { CalendarDate(Date(epochMilliseconds: $0)) }
            }
        }
        weightValues = collected.current

        var earliestActivity = "none found"
        do {
            var query = ActivitySearchQuery(start: 0, limit: 1, startDate: CalendarDate("2000-01-01")!, endDate: date)
            query.sortOrder = "asc"
            if let first = try await client.searchActivities(query).first {
                earliestActivity = first.startTimeLocal.flatMap { CalendarDate($0) }?.description ?? "unknown date"
            }
        } catch {
            earliestActivity = "failed: \(describe(error))"
        }

        Console.out("  sleep:      \(sleep)")
        Console.out("  daily:      \(summaries)")
        Console.out("  weight:     \(weights)")
        Console.out("  activities: earliest \(earliestActivity)")
        Console.out()
        return weightValues
    }

    func walkBack(
        name: String,
        span: Int,
        limit: CalendarDate,
        fetch: @Sendable (CalendarDate, CalendarDate) async throws -> [CalendarDate]
    ) async -> String {
        var end = date
        var emptyStreak = 0
        var earliest: CalendarDate?
        var chunks = 0
        var daysWithData = 0
        while end >= limit && emptyStreak < 6 {
            let start = max(end.adding(days: -(span - 1)), limit)
            do {
                let dates = try await fetch(start, end)
                chunks += 1
                if dates.isEmpty {
                    emptyStreak += 1
                } else {
                    emptyStreak = 0
                    daysWithData += Set(dates).count
                    let minimum = dates.min()!
                    earliest = earliest.map { min($0, minimum) } ?? minimum
                }
            } catch {
                return "stopped at \(start)…\(end) after \(chunks) chunks: \(describe(error)); earliest so far \(earliest?.description ?? "none")"
            }
            end = start.adding(days: -1)
        }
        let reason = emptyStreak >= 6 ? "6 empty chunks" : "reached \(historyYears)-year limit"
        return "earliest \(earliest?.description ?? "none"), \(daysWithData) days with data, \(chunks) chunks of \(span) days, stopped: \(reason)"
    }

    func printFacts(recentActivities: [SummarizedActivityDTO], strength: [SummarizedActivityDTO], weightValues: [Double]) async {
        Console.out("FACTS")
        if weightValues.isEmpty {
            Console.out("  weight unit: unknown (no weight entries found)")
        } else {
            let sorted = weightValues.sorted()
            let median = sorted[sorted.count / 2]
            let unit = median > 1000 ? "grams" : "kilograms"
            Console.out("  weight unit: \(unit) (\(weightValues.count) entries, median magnitude 10^\(Int(log10(max(median, 1)))))")
        }

        let withSets = strength.filter { !($0.summarizedExerciseSets ?? []).isEmpty }
        let sets = withSets.flatMap { $0.summarizedExerciseSets ?? [] }
        let weighted = sets.filter { ($0.maxWeight ?? 0) > 0 }
        Console.out("  activities in last 365 days (first page): \(recentActivities.count), strength: \(strength.count), with summarizedExerciseSets: \(withSets.count)")
        if !sets.isEmpty {
            let maxWeights = weighted.compactMap(\.maxWeight).sorted()
            let magnitude = maxWeights.isEmpty ? "n/a" : "10^\(Int(log10(Double(max(maxWeights[maxWeights.count / 2], 1)))))"
            Console.out("  exercise sets: \(sets.count) summaries, \(weighted.count) with maxWeight (median magnitude \(magnitude)), categories: \(Set(sets.compactMap(\.category)).count)")
        }

        do {
            let food = try await client.foodLogs(on: date, includeGoals: true, includeNutrition: true)
            let foods = food.loggedFoodsWithServingSizes?.count ?? 0
            let meals = food.mealDetails?.count ?? 0
            Console.out("  nutrition on \(date): \(foods) logged foods, \(meals) meal details, goals present: \(food.dailyNutritionGoals != nil)")
        } catch {
            Console.out("  nutrition on \(date): \(describe(error))")
        }
        Console.out()
    }

    func printRateLimits() {
        let all = metrics.current
        let limited = all.filter { $0.status == 429 }
        let failures = all.filter { $0.status == nil }
        var interestingHeaders: [String: String] = [:]
        for metric in all {
            for (name, value) in metric.headers where name.contains("rate") || name.contains("limit") || name == "retry-after" {
                interestingHeaders[name] = value
            }
        }
        let durations = all.map(\.duration).sorted()
        let median = durations.isEmpty ? 0 : durations[durations.count / 2]
        Console.out("RATE LIMITS")
        Console.out("  requests: \(all.count), HTTP 429: \(limited.count), network failures: \(failures.count), median latency: \(Int(median * 1000)) ms")
        for metric in limited {
            Console.out("  429 on \(metric.path): retry-after=\(metric.headers["retry-after"] ?? "-")")
        }
        if interestingHeaders.isEmpty {
            Console.out("  no rate-limit headers seen")
        } else {
            for (name, value) in interestingHeaders.sorted(by: { $0.key < $1.key }) {
                Console.out("  header \(name): \(value)")
            }
        }
        let statusCounts = Dictionary(grouping: all, by: { $0.status.map(String.init) ?? "net" }).mapValues(\.count)
        Console.out("  status counts: " + statusCounts.sorted(by: { $0.key < $1.key }).map { "\($0.key)×\($0.value)" }.joined(separator: ", "))
    }

    func describe(_ error: any Error) -> String {
        if let error = error as? GarminAPIError {
            switch error {
            case .http(let status, let body):
                let snippet = body.map { String($0.prefix(160)).replacingOccurrences(of: "\n", with: " ") } ?? ""
                return "HTTP \(status) \(snippet)"
            case .decoding(let underlying, _):
                return "decoding: \(String(String(describing: underlying).prefix(200)))"
            default:
                return error.localizedDescription
            }
        }
        return String(describing: error)
    }
}
