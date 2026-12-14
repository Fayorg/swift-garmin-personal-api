import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

actor TokenManager {
    static let tokenPath = "/personalapitoken-service/personal-api/personal-api-key/token"
    static let defaultLifetime: TimeInterval = 24 * 60 * 60

    private let keyProvider: any APIKeyProvider
    private let store: any TokenStore
    private let executor: RequestExecutor
    private let configuration: GarminPersonalAPIClient.Configuration
    private let timing: Timing
    private var cached: AccessToken?
    private var inFlight: Task<AccessToken, any Error>?

    init(
        keyProvider: any APIKeyProvider,
        store: any TokenStore,
        executor: RequestExecutor,
        configuration: GarminPersonalAPIClient.Configuration,
        timing: Timing
    ) {
        self.keyProvider = keyProvider
        self.store = store
        self.executor = executor
        self.configuration = configuration
        self.timing = timing
    }

    func validToken() async throws -> AccessToken {
        if let cached, isFresh(cached) {
            return cached
        }
        if inFlight == nil, let stored = await store.load(), isFresh(stored) {
            cached = stored
            return stored
        }
        return try await refresh()
    }

    func refresh() async throws -> AccessToken {
        if let inFlight {
            return try await inFlight.value
        }
        let task = Task { try await self.exchange() }
        inFlight = task
        defer { inFlight = nil }
        let token = try await task.value
        cached = token
        await store.save(token)
        return token
    }

    func invalidate(_ token: AccessToken) async {
        guard cached == nil || cached == token else {
            return
        }
        cached = nil
        if await store.load() == token {
            await store.clear()
        }
    }

    private func isFresh(_ token: AccessToken) -> Bool {
        token.remainingLifetime(at: timing.now()) > configuration.tokenRefreshMargin
    }

    private func exchange() async throws -> AccessToken {
        guard let key = try await keyProvider.apiKey() else {
            throw GarminAPIError.missingAPIKey
        }
        var request = URLRequest(url: try GarminPersonalAPIClient.makeURL(baseURL: configuration.baseURL, path: Self.tokenPath, query: []))
        request.httpMethod = "POST"
        request.timeoutInterval = configuration.timeout
        request.setValue("ApiKey \(key)", forHTTPHeaderField: "Authorization")
        request.setValue("*/*", forHTTPHeaderField: "Accept")
        request.setValue(configuration.userAgent, forHTTPHeaderField: "User-Agent")

        let result = try await executor.perform(request, path: Self.tokenPath)
        let status = result.response.statusCode
        switch status {
        case 200..<300:
            break
        case 401, 403:
            throw GarminAPIError.invalidAPIKey(status: status)
        case 429:
            throw GarminAPIError.rateLimited(retryAfter: result.retryAfter)
        default:
            throw GarminAPIError.http(status: status, body: GarminPersonalAPIClient.truncatedBody(result.data))
        }

        guard let token = Self.parseTokenBody(result.data) else {
            throw GarminAPIError.invalidTokenResponse
        }
        let issuedAt = timing.now()
        let expiry = JWT.expiry(of: token) ?? issuedAt.addingTimeInterval(Self.defaultLifetime)
        return AccessToken(value: token, expiresAt: expiry)
    }

    static func parseTokenBody(_ data: Data) -> String? {
        guard var text = String(data: data, encoding: .utf8)?.trimmingCharacters(in: .whitespacesAndNewlines) else {
            return nil
        }
        if text.hasPrefix("{"), let object = try? JSONDecoder().decode(JSONValue.self, from: data) {
            for key in ["access_token", "accessToken", "token", "jwt"] {
                if let value = object[key]?.stringValue {
                    text = value
                    break
                }
            }
        }
        if text.count >= 2, text.hasPrefix("\""), text.hasSuffix("\"") {
            text = String(text.dropFirst().dropLast())
        }
        if text.lowercased().hasPrefix("bearer ") {
            text = String(text.dropFirst(7))
        }
        return JWT.isWellFormed(text) ? text : nil
    }
}
