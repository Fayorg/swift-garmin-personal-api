import Foundation

public protocol APIKeyProvider: Sendable {
    func apiKey() async throws -> String?
}

public struct StaticAPIKeyProvider: APIKeyProvider {
    private let key: String

    public init(_ key: String) {
        self.key = key
    }

    public func apiKey() async throws -> String? {
        let trimmed = key.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : trimmed
    }
}

public struct EnvironmentAPIKeyProvider: APIKeyProvider {
    public static let defaultVariable = "GARMIN_PERSONAL_API_KEY"

    public let variable: String
    private let environment: @Sendable () -> [String: String]

    public init(variable: String = EnvironmentAPIKeyProvider.defaultVariable) {
        self.init(variable: variable, environment: { ProcessInfo.processInfo.environment })
    }

    init(variable: String, environment: @escaping @Sendable () -> [String: String]) {
        self.variable = variable
        self.environment = environment
    }

    public func apiKey() async throws -> String? {
        guard let value = environment()[variable]?.trimmingCharacters(in: .whitespacesAndNewlines), !value.isEmpty else {
            return nil
        }
        return value
    }
}

public struct FileAPIKeyProvider: APIKeyProvider {
    public static var defaultURL: URL {
        URL(fileURLWithPath: NSHomeDirectory(), isDirectory: true)
            .appendingPathComponent(".config", isDirectory: true)
            .appendingPathComponent("garmin", isDirectory: true)
            .appendingPathComponent("connect-personal-api-key", isDirectory: false)
    }

    public let url: URL

    public init(url: URL = FileAPIKeyProvider.defaultURL) {
        self.url = url
    }

    public func apiKey() async throws -> String? {
        guard FileManager.default.fileExists(atPath: url.path) else {
            return nil
        }
        let contents = try String(contentsOf: url, encoding: .utf8)
        let trimmed = contents.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : trimmed
    }
}

public struct ChainedAPIKeyProvider: APIKeyProvider {
    public let providers: [any APIKeyProvider]

    public init(_ providers: [any APIKeyProvider]) {
        self.providers = providers
    }

    public func apiKey() async throws -> String? {
        for provider in providers {
            if let key = try await provider.apiKey() {
                return key
            }
        }
        return nil
    }
}

extension APIKeyProvider where Self == ChainedAPIKeyProvider {
    public static var `default`: ChainedAPIKeyProvider {
        ChainedAPIKeyProvider([EnvironmentAPIKeyProvider(), FileAPIKeyProvider()])
    }
}

extension APIKeyProvider where Self == StaticAPIKeyProvider {
    public static func key(_ value: String) -> StaticAPIKeyProvider {
        StaticAPIKeyProvider(value)
    }
}
