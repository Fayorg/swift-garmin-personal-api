import Foundation
import Testing
@testable import GarminFIT

@Suite struct DecoderTests {
    typealias Field = FITTestEncoder.Field

    @Test func decodesHeaderAndScalarsInBothByteOrders() throws {
        for bigEndian in [false, true] {
            var encoder = FITTestEncoder()
            encoder.define(local: 0, global: 20, fields: [
                Field(253, .uint32), Field(0, .sint32), Field(3, .uint8), Field(5, .uint32), Field(13, .sint8),
                Field(2, .uint16), Field(30, .sint16), Field(40, .float32), Field(41, .float64), Field(42, .sint64), Field(43, .uint64),
            ], bigEndian: bigEndian)
            encoder.data(local: 0, [
                .int(1_000_000_000), .int(-1_234_567), .int(150), .int(42_000), .int(-5),
                .int(2_600), .int(-300), .double(1.5), .double(-2.25), .int(-9_000_000_000), .int(9_000_000_000),
            ])
            let file = try FITRawFile(data: encoder.file())
            #expect(file.headers.first?.protocolVersionString == "2.0")
            #expect(file.headers.first?.profileVersionString == "21.163")
            #expect(file.issues.isEmpty)
            let message = try #require(file.messages.first)
            #expect(message.globalNumber == 20)
            #expect(message.field(253)?.value == .int(1_000_000_000))
            #expect(message.field(0)?.value == .int(-1_234_567))
            #expect(message.field(3)?.value == .int(150))
            #expect(message.field(5)?.value == .int(42_000))
            #expect(message.field(13)?.value == .int(-5))
            #expect(message.field(2)?.value == .int(2_600))
            #expect(message.field(30)?.value == .int(-300))
            #expect(message.field(40)?.value == .double(1.5))
            #expect(message.field(41)?.value == .double(-2.25))
            #expect(message.field(42)?.value == .int(-9_000_000_000))
            #expect(message.field(43)?.value == .int(9_000_000_000))
        }
    }

    @Test func dropsInvalidValues() throws {
        var encoder = FITTestEncoder()
        encoder.define(local: 0, global: 20, fields: [
            Field(3, .uint8), Field(6, .uint16), Field(0, .sint32), Field(7, .uint32z), Field(8, .enumeration), Field(9, .string, count: 8), Field(10, .byte, count: 3), Field(11, .float32),
        ])
        encoder.data(local: 0, [.invalid, .invalid, .invalid, .invalid, .invalid, .invalid, .invalid, .invalid])
        let message = try #require(try FITRawFile(data: encoder.file()).messages.first)
        #expect(message.fields.isEmpty)
    }

    @Test func decodesArraysStringsAndBytes() throws {
        var encoder = FITTestEncoder()
        encoder.define(local: 0, global: 225, fields: [Field(7, .uint16, count: 3), Field(8, .uint16, count: 2), Field(1, .string, count: 16), Field(2, .byte, count: 3)])
        encoder.data(local: 0, [.ints([4, nil, 9]), .ints([12]), .string("Bench press"), .bytes([1, 2, 3])])
        let message = try #require(try FITRawFile(data: encoder.file()).messages.first)
        #expect(message.field(7)?.value == .array([.int(4), nil, .int(9)]))
        #expect(message.field(8)?.value == .array([.int(12)]))
        #expect(message.field(1)?.value == .string("Bench press"))
        #expect(message.field(2)?.value == .bytes([1, 2, 3]))
    }

    @Test func expandsCompressedTimestampsWithRollover() throws {
        var encoder = FITTestEncoder()
        encoder.define(local: 0, global: 20, fields: [Field(253, .uint32), Field(3, .uint8)])
        encoder.define(local: 1, global: 20, fields: [Field(3, .uint8)])
        encoder.data(local: 0, [.int(1_000), .int(100)])
        encoder.compressed(local: 1, timeOffset: 10, [.int(101)])
        encoder.compressed(local: 1, timeOffset: 30, [.int(102)])
        encoder.compressed(local: 1, timeOffset: 2, [.int(103)])
        let messages = try FITRawFile(data: encoder.file()).messages
        #expect(messages.map { $0.field(253)?.value.intValue } == [1_000, 1_002, 1_022, 1_026])
        #expect(messages.map { $0.field(3)?.value.intValue } == [100, 101, 102, 103])
    }

    @Test func decodesDeveloperFieldsWithTheirDescription() throws {
        var encoder = FITTestEncoder()
        encoder.define(local: 0, global: 206, fields: [Field(0, .uint8), Field(1, .uint8), Field(2, .uint8), Field(3, .string, count: 12), Field(8, .string, count: 8), Field(6, .uint8)])
        encoder.data(local: 0, [.int(0), .int(4), .int(Int64(FITBaseType.uint16.rawValue)), .string("Power"), .string("watts"), .int(1)])
        encoder.define(local: 1, global: 20, fields: [Field(253, .uint32)], developer: [FITTestEncoder.DeveloperField(4, .uint16)])
        encoder.data(local: 1, [.int(5_000)], developer: [.int(312)])
        let file = try FITRawFile(data: encoder.file())
        let description = try #require(file.developerFields[FITDeveloperFieldDescription.Key(developerDataIndex: 0, number: 4)])
        #expect(description.name == "Power")
        #expect(description.units == "watts")
        #expect(description.baseType == .uint16)
        #expect(file.messages.last?.developerFields.first?.value == .int(312))
    }

    @Test func decodesChainedFiles() throws {
        var first = FITTestEncoder()
        first.define(local: 0, global: 0, fields: [Field(0, .enumeration)])
        first.data(local: 0, [.int(4)])
        var second = FITTestEncoder()
        second.define(local: 0, global: 0, fields: [Field(0, .enumeration)])
        second.data(local: 0, [.int(9)])
        let file = try FITRawFile(data: first.file() + second.file(headerSize: 12))
        #expect(file.headers.count == 2)
        #expect(file.messages.map { $0.field(0)?.value } == [.int(4), .int(9)])
        #expect(file.issues.isEmpty)
    }

    @Test func reportsChecksumMismatchButKeepsMessages() throws {
        var encoder = FITTestEncoder()
        encoder.define(local: 0, global: 0, fields: [Field(0, .enumeration)])
        encoder.data(local: 0, [.int(4)])
        var bytes = [UInt8](encoder.file(corruptFileCRC: true))
        bytes[12] ^= 0xFF
        let file = try FITRawFile(data: Data(bytes))
        #expect(file.messages.count == 1)
        #expect(file.issues.contains(.fileCRCMismatch))
        #expect(file.issues.contains(.headerCRCMismatch))
    }

    @Test func acceptsHeadersWithoutChecksum() throws {
        var encoder = FITTestEncoder()
        encoder.define(local: 0, global: 0, fields: [Field(0, .enumeration)])
        encoder.data(local: 0, [.int(4)])
        let file = try FITRawFile(data: encoder.file(headerCRC: false))
        #expect(file.issues.isEmpty)
    }

    @Test func keepsWhatWasDecodedFromATruncatedFile() throws {
        var encoder = FITTestEncoder()
        encoder.define(local: 0, global: 20, fields: [Field(253, .uint32), Field(3, .uint8)])
        for second in 0..<10 {
            encoder.data(local: 0, [.int(Int64(1_000 + second)), .int(120)])
        }
        let data = encoder.file()
        let file = try FITRawFile(data: data.prefix(data.count - 8))
        #expect(file.messages.count == 9)
        #expect(file.issues.contains { if case .truncated = $0 { return true } else { return false } })
    }

    @Test func stopsAtDataForAnUndefinedLocalMessage() throws {
        var encoder = FITTestEncoder()
        encoder.define(local: 0, global: 0, fields: [Field(0, .enumeration)])
        encoder.data(local: 0, [.int(4)])
        encoder.raw([0x05, 0x01])
        let file = try FITRawFile(data: encoder.file())
        #expect(file.messages.count == 1)
        #expect(file.issues.contains(.undefinedLocalMessage(localType: 5, offset: 14 + 9 + 2)))
    }

    @Test func rejectsDataThatIsNotFIT() {
        #expect(throws: FITError.notFIT) {
            try FITRawFile(data: Data("hello, this is not a FIT file".utf8))
        }
        #expect(throws: FITError.notFIT) {
            try FITRawFile(data: Data())
        }
    }

    @Test func reportsTrailingGarbage() throws {
        var encoder = FITTestEncoder()
        encoder.define(local: 0, global: 0, fields: [Field(0, .enumeration)])
        encoder.data(local: 0, [.int(4)])
        let file = try FITRawFile(data: encoder.file() + Data([1, 2, 3]))
        #expect(file.issues == [.trailingBytes(count: 3)])
    }

    @Test func checksumsMatchKnownValues() {
        #expect(FITChecksum.crc32(Array("123456789".utf8)) == 0xCBF4_3926)
        #expect(FITChecksum.crc16(Array("123456789".utf8)) == 0xBB3D)
    }
}
