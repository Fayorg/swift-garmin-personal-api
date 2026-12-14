import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

public final class GarminPersonalAPIClient: Sendable {
    public struct Configuration: Sendable {
        public static let globalBaseURL = URL(string: "https://personal.connectapi.garmin.com")!
        public static let chinaBaseURL = URL(string: "https://personal.connectapi.garmin.cn")!

        public var baseURL: URL
        public var timeout: TimeInterval
        public var minRequestInterval: TimeInterval
        public var retryPolicy: RetryPolicy
        public var userAgent: String
        public var tokenRefreshMargin: TimeInterval
        public var metricsHandler: (@Sendable (RequestMetrics) -> Void)?

        public init(
            baseURL: URL = Configuration.globalBaseURL,
            timeout: TimeInterval = 60,
            minRequestInterval: TimeInterval = 1,
            retryPolicy: RetryPolicy = RetryPolicy(),
            userAgent: String = "swift-garmin-personal-api/\(GarminPersonalAPIClient.version)",
            tokenRefreshMargin: TimeInterval = 60 * 60,
            metricsHandler: (@Sendable (RequestMetrics) -> Void)? = nil
        ) {
            self.baseURL = baseURL
            self.timeout = timeout
            self.minRequestInterval = minRequestInterval
            self.retryPolicy = retryPolicy
            self.userAgent = userAgent
            self.tokenRefreshMargin = tokenRefreshMargin
            self.metricsHandler = metricsHandler
        }

        public var maxRetries: Int {
            get { retryPolicy.maxRetries }
            set { retryPolicy.maxRetries = newValue }
        }
    }

    public static let version = "0.2.0"

    public let configuration: Configuration
    let executor: RequestExecutor
    let tokenManager: TokenManager
    let timing: Timing

    public convenience init(
        apiKeyProvider: any APIKeyProvider = .default,
        configuration: Configuration = Configuration(),
        tokenStore: any TokenStore = InMemoryTokenStore(),
        transport: any HTTPTransport = URLSessionTransport()
    ) {
        self.init(
            apiKeyProvider: apiKeyProvider,
            configuration: configuration,
            tokenStore: tokenStore,
            transport: transport,
            timing: .live
        )
    }

    init(
        apiKeyProvider: any APIKeyProvider,
        configuration: Configuration,
        tokenStore: any TokenStore,
        transport: any HTTPTransport,
        timing: Timing
    ) {
        self.configuration = configuration
        self.timing = timing
        self.executor = RequestExecutor(
            transport: transport,
            retryPolicy: configuration.retryPolicy,
            minRequestInterval: configuration.minRequestInterval,
            timing: timing,
            metricsHandler: configuration.metricsHandler
        )
        self.tokenManager = TokenManager(
            keyProvider: apiKeyProvider,
            store: tokenStore,
            executor: executor,
            configuration: configuration,
            timing: timing
        )
    }

    public func accessToken(forceRefresh: Bool = false) async throws -> AccessToken {
        if forceRefresh {
            return try await tokenManager.refresh()
        }
        return try await tokenManager.validToken()
    }

    public func send<Response: Sendable>(_ endpoint: Endpoint<Response>) async throws -> Response {
        let raw = try await sendRaw(endpoint)
        return try endpoint.decode(raw)
    }

    public func sendRaw<Response: Sendable>(_ endpoint: Endpoint<Response>) async throws -> RawResponse {
        var refreshedAfterUnauthorized = false
        while true {
            let token = try await tokenManager.validToken()
            let url = try Self.makeURL(baseURL: configuration.baseURL, path: endpoint.path, query: endpoint.query)
            var request = URLRequest(url: url)
            request.httpMethod = "GET"
            request.timeoutInterval = configuration.timeout
            request.setValue("Bearer \(token.value)", forHTTPHeaderField: "Authorization")
            request.setValue(endpoint.accept, forHTTPHeaderField: "Accept")
            request.setValue(configuration.userAgent, forHTTPHeaderField: "User-Agent")

            let result = try await executor.perform(request, path: endpoint.path)
            let status = result.response.statusCode
            switch status {
            case 200..<300:
                return RawResponse(
                    url: url,
                    status: status,
                    headers: result.headers,
                    data: result.data,
                    fetchedAt: timing.now()
                )
            case 401:
                if refreshedAfterUnauthorized {
                    throw GarminAPIError.unauthorized
                }
                refreshedAfterUnauthorized = true
                await tokenManager.invalidate(token)
            case 429:
                throw GarminAPIError.rateLimited(retryAfter: result.retryAfter)
            default:
                throw GarminAPIError.http(status: status, body: Self.truncatedBody(result.data))
            }
        }
    }

    static func makeURL(baseURL: URL, path: String, query: [URLQueryItem]) throws -> URL {
        guard var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: false) else {
            throw GarminAPIError.transport(underlying: URLError(.badURL))
        }
        let basePath = components.path.hasSuffix("/") ? String(components.path.dropLast()) : components.path
        components.path = basePath + (path.hasPrefix("/") ? path : "/" + path)
        components.queryItems = query.isEmpty ? nil : query
        guard let url = components.url else {
            throw GarminAPIError.transport(underlying: URLError(.badURL))
        }
        return url
    }

    static func truncatedBody(_ data: Data, limit: Int = 2048) -> String? {
        guard !data.isEmpty else {
            return nil
        }
        let text = String(decoding: data.prefix(limit), as: UTF8.self)
        return data.count > limit ? text + "…" : text
    }
}
