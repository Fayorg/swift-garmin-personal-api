import Foundation
import Testing
@testable import GarminPersonalAPI

@Suite struct CalendarDateTests {
    @Test func parsesAndFormats() throws {
        let date = try #require(CalendarDate("2026-02-03"))
        #expect(date.year == 2026)
        #expect(date.month == 2)
        #expect(date.day == 3)
        #expect(date.description == "2026-02-03")
        #expect(CalendarDate("2026-02-03T10:00:00.0")?.description == "2026-02-03")
    }

    @Test(arguments: ["2026-02-30", "2026-13-01", "2026-1-01", "20260101", "", "2026-01-01x", "2025-02-29"])
    func rejectsInvalid(_ text: String) {
        #expect(CalendarDate(text) == nil)
    }

    @Test func leapDayIsValid() {
        #expect(CalendarDate("2028-02-29") != nil)
        #expect(CalendarDate("2000-02-29") != nil)
        #expect(CalendarDate("1900-02-29") == nil)
    }

    @Test func arithmeticAcrossMonthsAndYears() throws {
        let date = try #require(CalendarDate("2026-12-30"))
        #expect(date.adding(days: 3).description == "2027-01-02")
        #expect(date.adding(days: -365).description == "2025-12-30")
        #expect(CalendarDate("2028-02-28")!.adding(days: 1).description == "2028-02-29")
        #expect(date.distance(to: CalendarDate("2027-08-01")!) == 214)
    }

    @Test func dayNumberMatchesUnixEpoch() {
        #expect(CalendarDate("1970-01-01")!.dayNumber == 0)
        #expect(CalendarDate(dayNumber: 20_454).description == "2026-01-01")
        #expect(CalendarDate("1970-01-01")!.weekday == 5)
        #expect(CalendarDate("2026-12-14")!.weekday == 2)
    }

    @Test func rangesAreIterable() throws {
        let from = try #require(CalendarDate("2026-01-30"))
        let to = try #require(CalendarDate("2026-02-02"))
        #expect((from...to).map(\.description) == ["2026-01-30", "2026-01-31", "2026-02-01", "2026-02-02"])
        #expect((from...to).dayCount == 4)
    }

    @Test func chunking() throws {
        let range = CalendarDate("2026-01-01")!...CalendarDate("2026-03-01")!
        let forward = range.chunked(maxDays: 28)
        #expect(forward.map { "\($0.lowerBound)…\($0.upperBound)" } == ["2026-01-01…2026-01-28", "2026-01-29…2026-02-25", "2026-02-26…2026-03-01"])
        let backward = range.chunkedBackwards(maxDays: 28)
        #expect(backward.map { "\($0.lowerBound)…\($0.upperBound)" } == ["2026-02-02…2026-03-01", "2026-01-05…2026-02-01", "2026-01-01…2026-01-04"])
        #expect((range.lowerBound...range.lowerBound).chunked(maxDays: 5).count == 1)
    }

    @Test func conversionFromDateUsesTimeZone() throws {
        let instant = Date(timeIntervalSince1970: 1_767_222_000)
        #expect(CalendarDate(instant, in: TimeZone(identifier: "UTC")!).description == "2025-12-31")
        #expect(CalendarDate(instant, in: TimeZone(identifier: "Europe/Zurich")!).description == "2026-01-01")
        let start = CalendarDate("2026-01-01")!.startOfDay(in: TimeZone(identifier: "Europe/Zurich")!)
        #expect(start.timeIntervalSince1970 == 1_767_222_000)
    }

    @Test func codableAsString() throws {
        let encoded = try JSONEncoder().encode([CalendarDate("2026-01-15")!])
        #expect(String(decoding: encoded, as: UTF8.self) == #"["2026-01-15"]"#)
        #expect(try JSONDecoder().decode([CalendarDate].self, from: encoded) == [CalendarDate("2026-01-15")!])
    }

    @Test func epochMilliseconds() {
        let date = Date(epochMilliseconds: 1_767_853_800_000)
        #expect(date.timeIntervalSince1970 == 1_767_853_800)
        #expect(date.epochMilliseconds == 1_767_853_800_000)
    }
}
