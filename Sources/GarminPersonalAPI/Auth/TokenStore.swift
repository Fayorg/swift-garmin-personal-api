import Foundation

public struct AccessToken: Sendable, Hashable, Codable, CustomStringConvertible, CustomDebugStringConvertible {
    public let value: String
    public let expiresAt: Date

    public init(value: String, expiresAt: Date) {
        self.value = value
        self.expiresAt = expiresAt
    }

    public func remainingLifetime(at date: Date = Date()) -> TimeInterval {
        expiresAt.timeIntervalSince(date)
    }

    public var description: String {
        "AccessToken(expiresAt: \(ISO8601DateFormatter().string(from: expiresAt)))"
    }

    public var debugDescription: String {
        description
    }
}

public protocol TokenStore: Sendable {
    func load() async -> AccessToken?
    func save(_ token: AccessToken) async
    func clear() async
}

public actor InMemoryTokenStore: TokenStore {
    private var token: AccessToken?

    public init(token: AccessToken? = nil) {
        self.token = token
    }

    public func load() async -> AccessToken? {
        token
    }

    public func save(_ token: AccessToken) async {
        self.token = token
    }

    public func clear() async {
        token = nil
    }
}

public actor FileTokenStore: TokenStore {
    public static var defaultURL: URL {
        URL(fileURLWithPath: NSHomeDirectory(), isDirectory: true)
            .appendingPathComponent(".config", isDirectory: true)
            .appendingPathComponent("garmin", isDirectory: true)
            .appendingPathComponent("connect-personal-api-token.json", isDirectory: false)
    }

    public let url: URL

    public init(url: URL = FileTokenStore.defaultURL) {
        self.url = url
    }

    public func load() async -> AccessToken? {
        guard let data = try? Data(contentsOf: url) else {
            return nil
        }
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try? decoder.decode(AccessToken.self, from: data)
    }

    public func save(_ token: AccessToken) async {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        guard let data = try? encoder.encode(token) else {
            return
        }
        let manager = FileManager.default
        try? manager.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true, attributes: [.posixPermissions: 0o700])
        if !manager.fileExists(atPath: url.path) {
            manager.createFile(atPath: url.path, contents: nil, attributes: [.posixPermissions: 0o600])
        }
        try? manager.setAttributes([.posixPermissions: 0o600], ofItemAtPath: url.path)
        try? data.write(to: url)
    }

    public func clear() async {
        try? FileManager.default.removeItem(at: url)
    }
}

enum JWT {
    static func expiry(of token: String) -> Date? {
        let segments = token.split(separator: ".", omittingEmptySubsequences: false)
        guard segments.count == 3, let payload = base64URLDecode(String(segments[1])),
              let claims = try? JSONDecoder().decode(JSONValue.self, from: payload)
        else {
            return nil
        }
        guard let exp = claims["exp"].flatMap({ Double.coerce(from: $0) }) else {
            return nil
        }
        return Date(timeIntervalSince1970: exp)
    }

    static func isWellFormed(_ token: String) -> Bool {
        let segments = token.split(separator: ".", omittingEmptySubsequences: false)
        guard segments.count == 3, segments.allSatisfy({ !$0.isEmpty }) else {
            return false
        }
        guard let header = base64URLDecode(String(segments[0])), let payload = base64URLDecode(String(segments[1])) else {
            return false
        }
        return (try? JSONDecoder().decode(JSONValue.self, from: header))?.objectValue != nil
            && (try? JSONDecoder().decode(JSONValue.self, from: payload))?.objectValue != nil
    }

    static func base64URLDecode(_ text: String) -> Data? {
        var base64 = text.replacingOccurrences(of: "-", with: "+").replacingOccurrences(of: "_", with: "/")
        let remainder = base64.count % 4
        if remainder > 0 {
            base64 += String(repeating: "=", count: 4 - remainder)
        }
        return Data(base64Encoded: base64)
    }
}
