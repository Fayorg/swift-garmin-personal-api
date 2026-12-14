import Foundation
import Testing
@testable import GarminFIT

@Suite struct ZipTests {
    static func sampleFIT() -> Data {
        var encoder = FITTestEncoder()
        encoder.define(local: 0, global: 20, fields: [FITTestEncoder.Field(253, .uint32), FITTestEncoder.Field(3, .uint8)])
        for second in 0..<500 {
            encoder.data(local: 0, [.int(Int64(1_000 + second)), .int(Int64(100 + second % 50))])
        }
        return encoder.file()
    }

    @Test func readsAStoredEntry() throws {
        let fit = Self.sampleFIT()
        let zip = FITTestEncoder.storedZip(name: "1_ACTIVITY.fit", contents: fit)
        #expect(FITZip.isZip(zip))
        #expect(try FITZip.fitEntry(in: zip) == fit)
    }

    @Test func readsADeflatedEntryMadeByDitto() throws {
        let fit = Self.sampleFIT()
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent("garminfit-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: directory) }
        let source = directory.appendingPathComponent("1_ACTIVITY.fit")
        let archive = directory.appendingPathComponent("1.zip")
        try fit.write(to: source)
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/ditto")
        process.arguments = ["-c", "-k", "--norsrc", "--noextattr", source.path, archive.path]
        try process.run()
        process.waitUntilExit()
        #expect(process.terminationStatus == 0)
        let zip = try Data(contentsOf: archive)
        #expect(zip.count < fit.count)
        #expect(try FITZip.fitEntry(in: zip) == fit)
    }

    @Test func rejectsACorruptEntry() throws {
        var zip = [UInt8](FITTestEncoder.storedZip(name: "1_ACTIVITY.fit", contents: Self.sampleFIT()))
        zip[60] ^= 0xFF
        #expect(throws: FITError.zip("the entry checksum does not match")) {
            try FITZip.fitEntry(in: Data(zip))
        }
    }

    @Test func rejectsSomethingThatIsNotAZip() {
        #expect(throws: FITError.self) {
            try FITZip.fitEntry(in: Data(repeating: 7, count: 100))
        }
    }
}
