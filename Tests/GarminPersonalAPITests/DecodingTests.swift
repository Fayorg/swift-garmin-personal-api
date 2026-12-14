import Foundation
import Testing
@testable import GarminPersonalAPI

private struct Probe: Decodable, Equatable {
    var int: Int?
    var double: Double?
    var string: String?
    var bool: Bool?
    var ints: [Int]?
    var map: [String: Double]?
    var rows: [[JSONValue]]?

    enum CodingKeys: String, CodingKey {
        case int, double, string, bool, ints, map, rows
    }

    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        int = container.lenient(Int.self, forKey: .int)
        double = container.lenient(Double.self, forKey: .double)
        string = container.lenient(String.self, forKey: .string)
        bool = container.lenient(Bool.self, forKey: .bool)
        ints = container.lenientArray(Int.self, forKey: .ints)
        map = container.lenientDictionary(Double.self, forKey: .map)
        rows = container.lenientArray([JSONValue].self, forKey: .rows)
    }
}

private func probe(_ json: String) throws -> Probe {
    try JSONDecoder().decode(Probe.self, from: Data(json.utf8))
}

@Suite struct DecodingTests {
    @Test func fixtureCatalogCoversEverySchema() {
        #expect(generatedModelRoundTrips.count == 112)
    }

    @Test(arguments: generatedModelRoundTrips.keys.sorted())
    func fixtureDecodesAndRoundTrips(_ name: String) throws {
        let roundTrip = try #require(generatedModelRoundTrips[name])
        let result = try roundTrip(try fixtureData(named: name))
        #expect(result.reencoded == result.original)
    }

    @Test func integralDoubleDecodesAsInt() throws {
        #expect(try probe(#"{"int": 42.0}"#).int == 42)
        #expect(try probe(#"{"int": 42.5}"#).int == nil)
    }

    @Test func numericStringsAreCoerced() throws {
        let value = try probe(#"{"int": "17", "double": "72.5", "bool": "true"}"#)
        #expect(value.int == 17)
        #expect(value.double == 72.5)
        #expect(value.bool == true)
    }

    @Test func numbersDecodeAsStrings() throws {
        #expect(try probe(#"{"string": 1767853800000}"#).string == "1767853800000")
        #expect(try probe(#"{"string": 1.5}"#).string == "1.5")
        #expect(try probe(#"{"string": false}"#).string == "false")
    }

    @Test func intDecodesAsDouble() throws {
        #expect(try probe(#"{"double": 3}"#).double == 3)
    }

    @Test func missingNullAndUnknownFieldsAreTolerated() throws {
        let value = try probe(#"{"int": null, "unknown": {"nested": [1, 2]}}"#)
        #expect(value.int == nil)
        #expect(value.double == nil)
        #expect(value.ints == nil)
    }

    @Test func wrongTypesBecomeNilWithoutFailingTheRest() throws {
        let value = try probe(#"{"int": {"a": 1}, "double": [1], "string": {"x": 1}, "bool": "maybe", "ints": "nope", "map": 3, "rows": 4}"#)
        #expect(value == (try probe("{}")))
    }

    @Test func badArrayElementsAreDropped() throws {
        #expect(try probe(#"{"ints": [1, "2", null, "x", 3.0, {"a": 1}]}"#).ints == [1, 2, 3])
    }

    @Test func dictionaryValuesAreCoerced() throws {
        #expect(try probe(#"{"map": {"a": 1, "b": "2.5", "c": "x"}}"#).map == ["a": 1, "b": 2.5])
    }

    @Test func positionalRowsKeepNulls() throws {
        let rows = try #require(try probe(#"{"rows": [[1767853800000, 55], [1767853860000, null]]}"#).rows)
        #expect(rows == [[.number(1_767_853_800_000), .number(55)], [.number(1_767_853_860_000), .null]])
    }

    @Test func largeInt64SurvivesDecoding() throws {
        #expect(try probe(#"{"int": 9007199254740993}"#).int == 9_007_199_254_740_993)
    }

    @Test func nestedModelWithWrongShapeBecomesNil() throws {
        let json = #"{"userProfilePK": 1, "calendarDate": "2026-01-15", "sleepScores": {"overall": {"value": "81", "qualifierKey": "GOOD"}, "rem": 3}}"#
        let sleep = try JSONDecoder().decode(DailySleepDTO.self, from: Data(json.utf8))
        #expect(sleep.userProfilePK == 1)
        #expect(sleep.calendarDate == "2026-01-15")
        #expect(sleep.sleepScores?["overall"]?.value == 81)
        #expect(sleep.sleepScores?["overall"]?.qualifierKey == "GOOD")
        #expect(sleep.sleepScores?["rem"] == nil)
    }

    @Test func epochMillisecondTimestampsDecodeIntoStringFields() throws {
        let json = #"{"startTimestampGMT": 1767853800000}"#
        let report = try JSONDecoder().decode(BodyBatteryDailyReportDTO.self, from: Data(json.utf8))
        #expect(report.startTimestampGMT == "1767853800000")
    }

    @Test func localTimeAcceptsStringForm() throws {
        let value = try JSONDecoder().decode([LocalTime].self, from: Data(#"["18:59", "07:05:30", "23:01:02.5", {"hour": 1, "minute": 2}]"#.utf8))
        #expect(value[0] == LocalTime(hour: 18, minute: 59, nano: 0, second: 0))
        #expect(value[1] == LocalTime(hour: 7, minute: 5, nano: 0, second: 30))
        #expect(value[2] == LocalTime(hour: 23, minute: 1, nano: 500_000_000, second: 2))
        #expect(value[3] == LocalTime(hour: 1, minute: 2))
    }

    @Test func connectDateAcceptsStringAndNumberForms() throws {
        let value = try JSONDecoder().decode([ConnectDate].self, from: Data(#"["2026-01-15", "2026-01-15T07:30:00.0", 1767853800000, {"localDate": "2026-01-14"}]"#.utf8))
        #expect(value[0] == ConnectDate(localDate: "2026-01-15"))
        #expect(value[1] == ConnectDate(date: "2026-01-15T07:30:00.0"))
        #expect(value[2] == ConnectDate(date: "1767853800000"))
        #expect(value[3] == ConnectDate(localDate: "2026-01-14"))
    }

    @Test func topLevelWrongShapeStillThrows() {
        #expect(throws: (any Error).self) {
            try JSONDecoder().decode(DailySleepDTO.self, from: Data("[1, 2]".utf8))
        }
    }

    @Test func jsonValueRoundTripsAndSubscripts() throws {
        let value: JSONValue = ["a": [1, 2.5, "x", true, nil], "b": ["c": 1_767_853_800_000]]
        let data = try value.data()
        #expect(try JSONValue(data: data) == value)
        #expect(String(decoding: data, as: UTF8.self).contains("1767853800000"))
        #expect(value["a"]?[1]?.doubleValue == 2.5)
        #expect(value["a"]?[0]?.intValue == 1)
        #expect(value["a"]?[4]?.isNull == true)
        #expect(value["b"]?["c"]?.intValue == 1_767_853_800_000)
        #expect(value["missing"] == nil)
    }
}
