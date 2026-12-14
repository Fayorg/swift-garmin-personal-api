import Foundation
import Testing
@testable import GarminFIT

@Suite struct GarminProfileTests {
    typealias Field = FITWriter.Field

    static let start: Int64 = 1_165_042_800

    @Test func describesCommonMessages() throws {
        let profile = FITProfile.garmin
        #expect(profile.version == "21.223")
        #expect(profile.message(20)?.name == "record")
        #expect(profile.message(18)?.name == "session")
        #expect(profile.message(225)?.name == "set")
        #expect(profile.message(20)?.field(3)?.name == "heart_rate")
        #expect(profile.message(65_300) == nil)
        #expect(profile.name(of: 1, in: "manufacturer") == "garmin")
        #expect(profile.name(of: 1, in: "sport") == "running")
        #expect(profile.name(of: 1, in: "bench_press_exercise_name") == "barbell_bench_press")
        #expect(profile.name(of: 0, in: "squat_exercise_name") == "leg_press")
    }

    @Test func decodesAnActivityWithTheGarminProfile() throws {
        var writer = FITWriter()
        writer.define(local: 0, global: 0, fields: [Field(0, .enumeration), Field(1, .uint16), Field(2, .uint16), Field(4, .uint32)])
        writer.write(local: 0, [.int(4), .int(1), .int(1), .int(Self.start)])
        writer.define(local: 1, global: 20, fields: [Field(253, .uint32), Field(0, .sint32), Field(3, .uint8), Field(5, .uint32), Field(73, .uint32), Field(78, .uint32), Field(30, .uint8)])
        writer.write(local: 1, [.int(Self.start + 1), .int(536_870_912), .int(142), .int(1234), .int(2750), .int(3000), .int(0x80 | 52)])
        writer.define(local: 2, global: 21, fields: [Field(253, .uint32), Field(0, .enumeration), Field(1, .enumeration), Field(3, .uint32)])
        writer.write(local: 2, [.int(Self.start + 2), .int(0), .int(4), .int(1)])
        writer.define(local: 3, global: 225, fields: [Field(254, .uint32), Field(0, .uint32), Field(3, .uint16), Field(4, .uint16), Field(5, .uint8), Field(7, .uint16), Field(8, .uint16), Field(10, .uint16)])
        writer.write(local: 3, [.int(Self.start + 40), .int(40_000), .int(10), .int(960), .int(1), .int(0), .int(1), .int(3)])
        writer.define(local: 4, global: 18, fields: [Field(253, .uint32), Field(5, .enumeration), Field(6, .enumeration)])
        writer.write(local: 4, [.int(Self.start + 60), .int(1), .int(0)])
        let file = try FITFile(data: writer.data())
        #expect(file.undocumentedMessageCounts.isEmpty)
        let id = try #require(file.messages("file_id").first)
        #expect(id["type"] == .string("activity"))
        #expect(id["manufacturer"] == .string("garmin"))
        #expect(id["garmin_product"] == .string("hrm1"))
        let record = try #require(file.messages("record").first)
        #expect(record["heart_rate"] == .int(142))
        #expect(record["distance"]?.doubleValue == 12.34)
        #expect(record["enhanced_speed"]?.doubleValue == 2.75)
        #expect(record["enhanced_altitude"]?.doubleValue == 100)
        #expect(record["position_lat"]?.doubleValue == 45)
        #expect(record.field("position_lat")?.units == "degrees")
        #expect(record["left_right_balance"] == .int(0x80 | 52))
        let event = try #require(file.messages("event").first)
        #expect(event["event"] == .string("timer"))
        #expect(event["event_type"] == .string("stop_all"))
        #expect(event["timer_trigger"] == .string("auto"))
        let set = try #require(file.messages("set").first)
        #expect(set["set_type"] == .string("active"))
        #expect(set["category"] == .string("bench_press"))
        #expect(set["category_subtype"] == .int(1))
        #expect(set["weight"]?.doubleValue == 60)
        #expect(set["duration"]?.doubleValue == 40)
        #expect(set["message_index"] == .int(3))
        let session = try #require(file.messages("session").first)
        #expect(session["sport"] == .string("running"))
        #expect(session["sub_sport"] == .string("generic"))
    }
}
