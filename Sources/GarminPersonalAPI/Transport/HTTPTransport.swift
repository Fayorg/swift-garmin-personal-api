import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

public protocol HTTPTransport: Sendable {
    func send(_ request: URLRequest) async throws -> (Data, HTTPURLResponse)
}

public final class URLSessionTransport: HTTPTransport {
    private let session: URLSession

    public init(session: URLSession = URLSession(configuration: .ephemeral)) {
        self.session = session
    }

    public func send(_ request: URLRequest) async throws -> (Data, HTTPURLResponse) {
        let (data, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        return (data, http)
    }
}

public struct RawResponse: Sendable, Hashable {
    public let url: URL
    public let status: Int
    public let headers: [String: String]
    public let data: Data
    public let fetchedAt: Date

    public init(url: URL, status: Int, headers: [String: String], data: Data, fetchedAt: Date) {
        self.url = url
        self.status = status
        self.headers = headers
        self.data = data
        self.fetchedAt = fetchedAt
    }

    public var isEmpty: Bool {
        status == 204 || data.isEmpty
    }

    public func header(_ name: String) -> String? {
        headers[name.lowercased()]
    }

    public var bodyText: String? {
        String(data: data, encoding: .utf8)
    }
}

public struct RequestMetrics: Sendable {
    public let method: String
    public let path: String
    public let status: Int?
    public let bytes: Int
    public let duration: TimeInterval
    public let attempt: Int
    public let headers: [String: String]
    public let error: String?
}

extension HTTPURLResponse {
    var normalizedHeaders: [String: String] {
        var result: [String: String] = [:]
        for (key, value) in allHeaderFields {
            result[String(describing: key).lowercased()] = String(describing: value)
        }
        return result
    }
}
