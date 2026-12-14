import Foundation
@testable import GarminPersonalAPI

final class Locked<Value>: @unchecked Sendable {
    private let lock = NSLock()
    private var value: Value

    init(_ value: Value) {
        self.value = value
    }

    func withValue<Result>(_ body: (inout Value) throws -> Result) rethrows -> Result {
        lock.lock()
        defer { lock.unlock() }
        return try body(&value)
    }

    var current: Value {
        withValue { $0 }
    }
}

final class VirtualClock: Sendable {
    private let state = Locked((uptime: 1000.0, date: Date(timeIntervalSince1970: 1_767_225_600), sleeps: [TimeInterval]()))

    var sleeps: [TimeInterval] {
        state.current.sleeps
    }

    var now: Date {
        state.current.date
    }

    func advance(by seconds: TimeInterval) {
        state.withValue {
            $0.uptime += seconds
            $0.date = $0.date.addingTimeInterval(seconds)
        }
    }

    var timing: Timing {
        Timing(
            now: { self.state.current.date },
            uptime: { self.state.current.uptime },
            sleep: { seconds in
                self.state.withValue {
                    $0.sleeps.append(seconds)
                    $0.uptime += seconds
                    $0.date = $0.date.addingTimeInterval(seconds)
                }
            },
            random: { 1.0 }
        )
    }
}

struct StubResponse: Sendable {
    var status: Int
    var body: Data
    var headers: [String: String]

    init(status: Int = 200, body: Data = Data(), headers: [String: String] = [:]) {
        self.status = status
        self.body = body
        self.headers = headers
    }

    static func json(_ text: String, status: Int = 200) -> StubResponse {
        StubResponse(status: status, body: Data(text.utf8), headers: ["Content-Type": "application/json"])
    }

    static func text(_ text: String, status: Int = 200) -> StubResponse {
        StubResponse(status: status, body: Data(text.utf8), headers: ["Content-Type": "text/plain"])
    }
}

final class MockTransport: HTTPTransport {
    typealias Handler = @Sendable (URLRequest, Int) async throws -> StubResponse

    private let handler: Handler
    private let recorded = Locked([URLRequest]())

    init(handler: @escaping Handler) {
        self.handler = handler
    }

    var requests: [URLRequest] {
        recorded.current
    }

    func requests(toPathContaining fragment: String) -> [URLRequest] {
        requests.filter { $0.url?.path.contains(fragment) == true }
    }

    func send(_ request: URLRequest) async throws -> (Data, HTTPURLResponse) {
        let index = recorded.withValue { list -> Int in
            list.append(request)
            return list.count - 1
        }
        let stub = try await handler(request, index)
        let response = HTTPURLResponse(url: request.url!, statusCode: stub.status, httpVersion: "HTTP/1.1", headerFields: stub.headers)!
        return (stub.body, response)
    }
}

enum TestJWT {
    static func make(expiresAt: Date) -> String {
        let header = encode(#"{"alg":"RS256","typ":"JWT"}"#)
        let payload = encode(#"{"sub":"test-user","exp":\#(Int(expiresAt.timeIntervalSince1970))}"#)
        return "\(header).\(payload).c2lnbmF0dXJl"
    }

    private static func encode(_ text: String) -> String {
        Data(text.utf8).base64EncodedString()
            .replacingOccurrences(of: "+", with: "-")
            .replacingOccurrences(of: "/", with: "_")
            .replacingOccurrences(of: "=", with: "")
    }
}

let tokenPathFragment = "personal-api-key/token"

func isTokenRequest(_ request: URLRequest) -> Bool {
    request.url?.path.contains(tokenPathFragment) == true
}

func makeClient(
    clock: VirtualClock,
    key: String? = "test-api-key",
    tokenStore: any TokenStore = InMemoryTokenStore(),
    retryPolicy: RetryPolicy = RetryPolicy(jitter: false),
    minRequestInterval: TimeInterval = 0,
    transport: MockTransport
) -> GarminPersonalAPIClient {
    let provider: any APIKeyProvider = key.map { StaticAPIKeyProvider($0) } ?? ChainedAPIKeyProvider([])
    return GarminPersonalAPIClient(
        apiKeyProvider: provider,
        configuration: GarminPersonalAPIClient.Configuration(
            minRequestInterval: minRequestInterval,
            retryPolicy: retryPolicy
        ),
        tokenStore: tokenStore,
        transport: transport,
        timing: clock.timing
    )
}

func tokenThenData(clock: VirtualClock, lifetime: TimeInterval = 24 * 3600, data: @escaping @Sendable (URLRequest) -> StubResponse) -> MockTransport {
    MockTransport { request, _ in
        if isTokenRequest(request) {
            return .text(TestJWT.make(expiresAt: clock.now.addingTimeInterval(lifetime)))
        }
        return data(request)
    }
}

struct FixtureRoundTrip {
    let original: JSONValue
    let reencoded: JSONValue

    init<Model: Codable>(_ type: Model.Type, data: Data) throws {
        original = try JSONDecoder().decode(JSONValue.self, from: data)
        let model = try JSONDecoder().decode(Model.self, from: data)
        let encoded = try JSONEncoder().encode(model)
        reencoded = try JSONDecoder().decode(JSONValue.self, from: encoded)
    }
}

func fixtureData(named name: String) throws -> Data {
    guard let url = Bundle.module.url(forResource: name, withExtension: "json", subdirectory: "Fixtures") else {
        throw CocoaError(.fileNoSuchFile)
    }
    return try Data(contentsOf: url)
}
