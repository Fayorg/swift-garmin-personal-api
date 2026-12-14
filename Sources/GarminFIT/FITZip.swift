import Compression
import Foundation

public enum FITZip {
    public static func isZip(_ data: Data) -> Bool {
        data.count >= 4 && data.starts(with: [0x50, 0x4B, 0x03, 0x04])
    }

    public static func fitEntry(in data: Data) throws -> Data {
        let bytes = [UInt8](data)
        let entries = try centralDirectory(bytes)
        guard let entry = entries.first(where: { $0.name.lowercased().hasSuffix(".fit") }) ?? entries.first else {
            throw FITError.zip("the archive is empty")
        }
        return try extract(entry, from: bytes)
    }

    struct Entry {
        let name: String
        let method: UInt16
        let flags: UInt16
        let crc32: UInt32
        let compressedSize: Int
        let size: Int
        let localHeaderOffset: Int
    }

    static func centralDirectory(_ bytes: [UInt8]) throws -> [Entry] {
        guard bytes.count >= 22 else {
            throw FITError.zip("the archive is too short")
        }
        let lowest = max(0, bytes.count - 22 - 65_535)
        var eocd: Int?
        var position = bytes.count - 22
        while position >= lowest {
            if uint32(bytes, position) == 0x0605_4B50 {
                eocd = position
                break
            }
            position -= 1
        }
        guard let eocd else {
            throw FITError.zip("no end of central directory record")
        }
        let count = Int(uint16(bytes, eocd + 10))
        let directorySize = Int(uint32(bytes, eocd + 12))
        let directoryOffset = Int(uint32(bytes, eocd + 16))
        guard directoryOffset != 0xFFFF_FFFF, count != 0xFFFF else {
            throw FITError.zip("ZIP64 archives are not supported")
        }
        guard directoryOffset + directorySize <= eocd else {
            throw FITError.zip("the central directory is out of bounds")
        }
        var entries: [Entry] = []
        var offset = directoryOffset
        for _ in 0..<count {
            guard offset + 46 <= bytes.count, uint32(bytes, offset) == 0x0201_4B50 else {
                throw FITError.zip("bad central directory entry")
            }
            let nameLength = Int(uint16(bytes, offset + 28))
            let extraLength = Int(uint16(bytes, offset + 30))
            let commentLength = Int(uint16(bytes, offset + 32))
            guard offset + 46 + nameLength <= bytes.count else {
                throw FITError.zip("bad central directory entry")
            }
            let name = String(decoding: bytes[(offset + 46)..<(offset + 46 + nameLength)], as: UTF8.self)
            entries.append(Entry(
                name: name,
                method: uint16(bytes, offset + 10),
                flags: uint16(bytes, offset + 8),
                crc32: uint32(bytes, offset + 16),
                compressedSize: Int(uint32(bytes, offset + 20)),
                size: Int(uint32(bytes, offset + 24)),
                localHeaderOffset: Int(uint32(bytes, offset + 42))
            ))
            offset += 46 + nameLength + extraLength + commentLength
        }
        return entries
    }

    static func extract(_ entry: Entry, from bytes: [UInt8]) throws -> Data {
        guard entry.flags & 1 == 0 else {
            throw FITError.zip("encrypted entries are not supported")
        }
        guard entry.size != 0xFFFF_FFFF, entry.compressedSize != 0xFFFF_FFFF else {
            throw FITError.zip("ZIP64 entries are not supported")
        }
        let header = entry.localHeaderOffset
        guard header + 30 <= bytes.count, uint32(bytes, header) == 0x0403_4B50 else {
            throw FITError.zip("bad local file header")
        }
        let start = header + 30 + Int(uint16(bytes, header + 26)) + Int(uint16(bytes, header + 28))
        guard start + entry.compressedSize <= bytes.count else {
            throw FITError.zip("the entry is truncated")
        }
        let compressed = Array(bytes[start..<(start + entry.compressedSize)])
        let output: [UInt8]
        switch entry.method {
        case 0:
            output = compressed
        case 8:
            output = try inflate(compressed, size: entry.size)
        default:
            throw FITError.zip("compression method \(entry.method) is not supported")
        }
        guard output.count == entry.size else {
            throw FITError.zip("the entry has the wrong size")
        }
        guard FITChecksum.crc32(output) == entry.crc32 else {
            throw FITError.zip("the entry checksum does not match")
        }
        return Data(output)
    }

    static func inflate(_ input: [UInt8], size: Int) throws -> [UInt8] {
        guard size > 0 else {
            return []
        }
        var output = [UInt8](repeating: 0, count: size + 1)
        let written = input.withUnsafeBufferPointer { source in
            output.withUnsafeMutableBufferPointer { destination in
                compression_decode_buffer(destination.baseAddress!, destination.count, source.baseAddress!, source.count, nil, COMPRESSION_ZLIB)
            }
        }
        guard written > 0 else {
            throw FITError.zip("the entry could not be inflated")
        }
        return Array(output.prefix(written))
    }

    static func uint16(_ bytes: [UInt8], _ offset: Int) -> UInt16 {
        UInt16(bytes[offset]) | UInt16(bytes[offset + 1]) << 8
    }

    static func uint32(_ bytes: [UInt8], _ offset: Int) -> UInt32 {
        UInt32(bytes[offset]) | UInt32(bytes[offset + 1]) << 8 | UInt32(bytes[offset + 2]) << 16 | UInt32(bytes[offset + 3]) << 24
    }
}
