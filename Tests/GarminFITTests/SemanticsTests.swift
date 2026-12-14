import Foundation
import Testing
@testable import GarminFIT

@Suite struct SemanticsTests {
    typealias Field = FITWriter.Field

    static let sport = FITProfile.EnumTable("sport", [0: "generic", 1: "running"])
    static let event = FITProfile.EnumTable("event", [0: "timer", 42: "front_gear_change"])
    static let trigger = FITProfile.EnumTable("timer_trigger", [0: "manual", 1: "auto"])
    static let category = FITProfile.EnumTable("exercise_category", [0: "bench_press", 1: "calf_raise"])

    static let profile = FITProfile(version: "test", messages: [
        FITProfile.Message(20, "record", [
            FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
            FITProfile.Field(0, "position_lat", .base(.sint32), units: "semicircles"),
            FITProfile.Field(2, "altitude", .base(.uint16), scale: 5, offset: 500, units: "m", components: [FITProfile.Component(78, bits: 16, scale: 5, offset: 500, units: "m")]),
            FITProfile.Field(3, "heart_rate", .base(.uint8), units: "bpm"),
            FITProfile.Field(5, "distance", .base(.uint32), scale: 100, units: "m"),
            FITProfile.Field(6, "speed", .base(.uint16), scale: 1000, units: "m/s", components: [FITProfile.Component(73, bits: 16, scale: 1000, units: "m/s")]),
            FITProfile.Field(8, "compressed_speed_distance", .base(.byte), array: true, components: [
                FITProfile.Component(6, bits: 12, scale: 100, units: "m/s"),
                FITProfile.Component(5, bits: 12, scale: 16, units: "m", accumulate: true),
            ]),
            FITProfile.Field(73, "enhanced_speed", .base(.uint32), scale: 1000, units: "m/s"),
            FITProfile.Field(78, "enhanced_altitude", .base(.uint32), scale: 5, offset: 500, units: "m"),
        ]),
        FITProfile.Message(21, "event", [
            FITProfile.Field(0, "event", .enumeration(event)),
            FITProfile.Field(3, "data", .base(.uint32), subfields: [
                FITProfile.Subfield("timer_trigger", .enumeration(trigger), references: [FITProfile.Reference(0, 0)]),
                FITProfile.Subfield("gear_change_data", .base(.uint32), components: [
                    FITProfile.Component(9, bits: 8),
                    FITProfile.Component(10, bits: 8),
                ], references: [FITProfile.Reference(0, 42)]),
            ]),
            FITProfile.Field(9, "rear_gear_num", .base(.uint8z)),
            FITProfile.Field(10, "rear_gear", .base(.uint8z)),
        ]),
        FITProfile.Message(18, "session", [
            FITProfile.Field(2, "start_time", .dateTime),
            FITProfile.Field(5, "sport", .enumeration(sport)),
            FITProfile.Field(7, "total_elapsed_time", .base(.uint32), scale: 1000, units: "s"),
            FITProfile.Field(20, "is_swim", .bool),
        ]),
        FITProfile.Message(34, "activity", [
            FITProfile.Field(5, "local_timestamp", .localDateTime),
        ]),
        FITProfile.Message(225, "set", [
            FITProfile.Field(7, "category", .enumeration(category), array: true),
            FITProfile.Field(4, "weight", .base(.uint16), scale: 16, units: "kg"),
        ]),
    ], enums: [sport, event, trigger, category])

    static func decode(_ build: (inout FITWriter) -> Void) throws -> FITFile {
        var encoder = FITWriter()
        build(&encoder)
        return try FITFile(data: encoder.data(), profile: profile)
    }

    @Test func appliesScaleOffsetUnitsAndComponents() throws {
        let file = try Self.decode { encoder in
            encoder.define(local: 0, global: 20, fields: [Field(253, .uint32), Field(0, .sint32), Field(2, .uint16), Field(3, .uint8), Field(6, .uint16)])
            encoder.write(local: 0, [.int(1_000_000_000), .int(1 << 30), .int(2_600), .int(151), .int(2_610)])
        }
        let record = try #require(file.messages.first)
        #expect(record.name == "record")
        #expect(record.timestamp == FITFile.epoch.addingTimeInterval(1_000_000_000))
        #expect(record["position_lat"] == .double(90))
        #expect(record.field("position_lat")?.units == "degrees")
        #expect(record["altitude"] == .double(20))
        #expect(record["enhanced_altitude"] == .double(20))
        #expect(record["heart_rate"] == .int(151))
        #expect(record.field("heart_rate")?.units == "bpm")
        #expect(record["speed"]?.doubleValue.map { ($0 * 1000).rounded() } == 2_610)
        #expect(record["enhanced_speed"]?.doubleValue.map { ($0 * 1000).rounded() } == 2_610)
    }

    @Test func keepsTheRecordedValueWhenAComponentTargetIsPresent() throws {
        let file = try Self.decode { encoder in
            encoder.define(local: 0, global: 20, fields: [Field(6, .uint16), Field(73, .uint32)])
            encoder.write(local: 0, [.int(2_610), .int(70_000)])
        }
        let record = try #require(file.messages.first)
        #expect(record.fields.filter { $0.name == "enhanced_speed" }.count == 1)
        #expect(record["enhanced_speed"] == .double(70))
    }

    @Test func accumulatesRollingComponents() throws {
        func packed(speed: Int, distance: Int) -> FITWriter.Value {
            let bits = speed | distance << 12
            return .bytes([UInt8(bits & 0xFF), UInt8(bits >> 8 & 0xFF), UInt8(bits >> 16 & 0xFF)])
        }
        let file = try Self.decode { encoder in
            encoder.define(local: 0, global: 20, fields: [Field(8, .byte, count: 3)])
            encoder.write(local: 0, [packed(speed: 250, distance: 4_000)])
            encoder.write(local: 0, [packed(speed: 260, distance: 4_090)])
            encoder.write(local: 0, [packed(speed: 270, distance: 10)])
        }
        #expect(file.messages.map { $0["distance"]?.doubleValue } == [250, 255.625, 256.625])
        #expect(file.messages.map { $0["speed"]?.doubleValue } == [2.5, 2.6, 2.7])
        #expect(file.messages.allSatisfy { $0["compressed_speed_distance"] == nil })
    }

    @Test func namesEnumsAndKeepsUnknownValues() throws {
        let file = try Self.decode { encoder in
            encoder.define(local: 0, global: 18, fields: [Field(5, .enumeration), Field(7, .uint32), Field(20, .enumeration)])
            encoder.write(local: 0, [.int(1), .int(2_710_400), .int(0)])
            encoder.write(local: 0, [.int(99), .int(1_000), .int(1)])
        }
        #expect(file.messages[0]["sport"] == .string("running"))
        #expect(file.messages[0]["total_elapsed_time"] == .double(2_710.4))
        #expect(file.messages[0]["is_swim"] == .bool(false))
        #expect(file.messages[1]["sport"] == .int(99))
        #expect(file.messages[1]["is_swim"] == .bool(true))
    }

    @Test func resolvesSubfieldsFromTheirReferenceField() throws {
        let file = try Self.decode { encoder in
            encoder.define(local: 0, global: 21, fields: [Field(0, .enumeration), Field(3, .uint32)])
            encoder.write(local: 0, [.int(0), .int(1)])
            encoder.write(local: 0, [.int(42), .int(0x0B03)])
            encoder.write(local: 0, [.int(7), .int(5)])
        }
        #expect(file.messages[0]["timer_trigger"] == .string("auto"))
        #expect(file.messages[1]["gear_change_data"] == .int(0x0B03))
        #expect(file.messages[1]["rear_gear_num"] == .int(3))
        #expect(file.messages[1]["rear_gear"] == .int(11))
        #expect(file.messages[2]["data"] == .int(5))
    }

    @Test func decodesArraysOfEnumsAndScaledValues() throws {
        let file = try Self.decode { encoder in
            encoder.define(local: 0, global: 225, fields: [Field(7, .uint16, count: 2), Field(4, .uint16)])
            encoder.write(local: 0, [.ints([0, 1]), .int(1_600)])
        }
        #expect(file.messages[0]["category"] == .array([.string("bench_press"), .string("calf_raise")]))
        #expect(file.messages[0]["weight"] == .double(100))
        #expect(file.messages[0].field("weight")?.units == "kg")
    }

    @Test func decodesLocalTimes() throws {
        let file = try Self.decode { encoder in
            encoder.define(local: 0, global: 34, fields: [Field(5, .uint32)])
            encoder.write(local: 0, [.int(1_100_000_000)])
        }
        #expect(file.messages[0]["local_timestamp"] == .localDate(FITFile.epoch.addingTimeInterval(1_100_000_000)))
    }

    @Test func keepsUndocumentedMessagesAndFieldsByNumber() throws {
        let file = try Self.decode { encoder in
            encoder.define(local: 0, global: 233, fields: [Field(1, .uint16)])
            encoder.write(local: 0, [.int(7)])
            encoder.write(local: 0, [.int(8)])
            encoder.define(local: 1, global: 20, fields: [Field(3, .uint8), Field(200, .uint8)])
            encoder.write(local: 1, [.int(140), .int(9)])
        }
        #expect(file.messages[0].name == nil)
        #expect(file.messages[0]["field_1"] == .int(7))
        #expect(file.undocumentedMessageCounts == [233: 2])
        #expect(file.messages[2]["field_200"] == .int(9))
    }

    @Test func namesDeveloperFields() throws {
        let file = try Self.decode { encoder in
            encoder.define(local: 0, global: 206, fields: [Field(0, .uint8), Field(1, .uint8), Field(2, .uint8), Field(3, .string, count: 12), Field(8, .string, count: 8), Field(6, .uint8)])
            encoder.write(local: 0, [.int(0), .int(4), .int(Int64(FITBaseType.uint16.rawValue)), .string("Form power"), .string("watts"), .int(10)])
            encoder.define(local: 1, global: 20, fields: [Field(3, .uint8)], developer: [FITWriter.DeveloperField(4, .uint16)])
            encoder.write(local: 1, [.int(150)], developer: [.int(3_120)])
        }
        let field = try #require(file.messages.last?.field("Form power"))
        #expect(field.value == .double(312))
        #expect(field.units == "watts")
        #expect(field.isDeveloperField)
    }

    @Test func readsZippedAndBareFiles() throws {
        var encoder = FITWriter()
        encoder.define(local: 0, global: 18, fields: [Field(5, .enumeration)])
        encoder.write(local: 0, [.int(1)])
        let fit = encoder.data()
        let zipped = try FITFile(zip: FITWriter.zip(name: "1_ACTIVITY.fit", contents: fit), profile: Self.profile)
        let bare = try FITFile(zip: fit, profile: Self.profile)
        #expect(zipped.messages == bare.messages)
        #expect(zipped.messages.first?["sport"] == .string("running"))
        #expect(zipped.checksumValid)
        #expect(zipped.isComplete)
    }
}
