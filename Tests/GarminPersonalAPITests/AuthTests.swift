import Foundation
import Testing
@testable import GarminPersonalAPI

@Suite struct AuthTests {
    @Test func tokenExchangeSendsAPIKeyHeader() async throws {
        let clock = VirtualClock()
        let transport = tokenThenData(clock: clock) { _ in .json("[]") }
        let client = makeClient(clock: clock, key: "  secret-key\n", transport: transport)

        _ = try await client.activityTypes()

        let tokenRequest = try #require(transport.requests(toPathContaining: tokenPathFragment).first)
        #expect(tokenRequest.httpMethod == "POST")
        #expect(tokenRequest.url?.absoluteString == "https://personal.connectapi.garmin.com/personalapitoken-service/personal-api/personal-api-key/token")
        #expect(tokenRequest.value(forHTTPHeaderField: "Authorization") == "ApiKey secret-key")
        #expect(tokenRequest.value(forHTTPHeaderField: "Accept") == "*/*")

        let dataRequest = try #require(transport.requests.last)
        let bearer = try #require(dataRequest.value(forHTTPHeaderField: "Authorization"))
        #expect(bearer.hasPrefix("Bearer "))
        #expect(JWT.isWellFormed(String(bearer.dropFirst(7))))
    }

    @Test func plainTextJWTIsParsedAndExpiryExtracted() async throws {
        let clock = VirtualClock()
        let expiry = clock.now.addingTimeInterval(7200)
        let transport = MockTransport { _, _ in .text(TestJWT.make(expiresAt: expiry) + "\n") }
        let client = makeClient(clock: clock, transport: transport)

        let token = try await client.accessToken()

        #expect(token.expiresAt.timeIntervalSince1970 == expiry.timeIntervalSince1970.rounded(.down))
        #expect(!token.description.contains(token.value))
    }

    @Test(arguments: [
        #"""
        "TOKEN"
        """#,
        #"{"access_token":"TOKEN"}"#,
        "Bearer TOKEN",
    ])
    func tokenBodyVariantsAreAccepted(template: String) throws {
        let jwt = TestJWT.make(expiresAt: Date(timeIntervalSince1970: 2_000_000_000))
        let body = Data(template.replacingOccurrences(of: "TOKEN", with: jwt).utf8)
        #expect(TokenManager.parseTokenBody(body) == jwt)
    }

    @Test func nonJWTTokenBodyThrowsInvalidTokenResponse() async throws {
        let clock = VirtualClock()
        let transport = MockTransport { _, _ in .text("<html>maintenance</html>") }
        let client = makeClient(clock: clock, transport: transport)

        await #expect {
            try await client.accessToken()
        } throws: { error in
            if case GarminAPIError.invalidTokenResponse = error { return true }
            return false
        }
    }

    @Test func cachedTokenIsReusedWhenMoreThanAnHourRemains() async throws {
        let clock = VirtualClock()
        let transport = tokenThenData(clock: clock, lifetime: 3 * 3600) { _ in .json("[]") }
        let client = makeClient(clock: clock, transport: transport)

        _ = try await client.activityTypes()
        clock.advance(by: 3600)
        _ = try await client.activityTypes()

        #expect(transport.requests(toPathContaining: tokenPathFragment).count == 1)
    }

    @Test func tokenIsRefreshedWhenLessThanAnHourRemains() async throws {
        let clock = VirtualClock()
        let transport = tokenThenData(clock: clock, lifetime: 3 * 3600) { _ in .json("[]") }
        let client = makeClient(clock: clock, transport: transport)

        _ = try await client.activityTypes()
        clock.advance(by: 2 * 3600 + 60)
        _ = try await client.activityTypes()

        #expect(transport.requests(toPathContaining: tokenPathFragment).count == 2)
    }

    @Test func storedTokenIsUsedWithoutExchange() async throws {
        let clock = VirtualClock()
        let stored = AccessToken(value: TestJWT.make(expiresAt: clock.now.addingTimeInterval(20 * 3600)), expiresAt: clock.now.addingTimeInterval(20 * 3600))
        let transport = tokenThenData(clock: clock) { _ in .json("[]") }
        let client = makeClient(clock: clock, tokenStore: InMemoryTokenStore(token: stored), transport: transport)

        _ = try await client.activityTypes()

        #expect(transport.requests(toPathContaining: tokenPathFragment).isEmpty)
        #expect(transport.requests.first?.value(forHTTPHeaderField: "Authorization") == "Bearer \(stored.value)")
    }

    @Test func exchangedTokenIsSavedToStore() async throws {
        let clock = VirtualClock()
        let store = InMemoryTokenStore()
        let transport = tokenThenData(clock: clock) { _ in .json("[]") }
        let client = makeClient(clock: clock, tokenStore: store, transport: transport)

        let token = try await client.accessToken()

        #expect(await store.load() == token)
    }

    @Test func concurrentCallersShareOneExchange() async throws {
        let clock = VirtualClock()
        let transport = MockTransport { request, _ in
            if isTokenRequest(request) {
                try await Task.sleep(nanoseconds: 50_000_000)
                return .text(TestJWT.make(expiresAt: Date().addingTimeInterval(86_400 * 365 * 30)))
            }
            return .json("[]")
        }
        let client = makeClient(clock: clock, transport: transport)

        try await withThrowingTaskGroup(of: Void.self) { group in
            for _ in 0..<10 {
                group.addTask { _ = try await client.activityTypes() }
            }
            try await group.waitForAll()
        }

        #expect(transport.requests(toPathContaining: tokenPathFragment).count == 1)
        #expect(transport.requests.count == 11)
    }

    @Test func unauthorizedDataCallRefreshesOnceAndRetries() async throws {
        let clock = VirtualClock()
        let dataCalls = Locked(0)
        let transport = tokenThenData(clock: clock) { _ in
            let call = dataCalls.withValue { value -> Int in
                value += 1
                return value
            }
            return call == 1 ? StubResponse(status: 401) : .json("[]")
        }
        let client = makeClient(clock: clock, transport: transport)

        let types = try await client.activityTypes()

        #expect(types.isEmpty)
        #expect(transport.requests(toPathContaining: tokenPathFragment).count == 2)
        #expect(dataCalls.current == 2)
    }

    @Test func repeatedUnauthorizedThrows() async throws {
        let clock = VirtualClock()
        let transport = tokenThenData(clock: clock) { _ in StubResponse(status: 401) }
        let client = makeClient(clock: clock, transport: transport)

        await #expect {
            try await client.activityTypes()
        } throws: { error in
            if case GarminAPIError.unauthorized = error { return true }
            return false
        }
        #expect(transport.requests(toPathContaining: tokenPathFragment).count == 2)
        #expect(transport.requests.count == 4)
    }

    @Test(arguments: [401, 403])
    func rejectedKeyThrowsInvalidAPIKey(status: Int) async throws {
        let clock = VirtualClock()
        let transport = MockTransport { _, _ in StubResponse(status: status) }
        let client = makeClient(clock: clock, transport: transport)

        await #expect {
            try await client.profileSettings()
        } throws: { error in
            if case GarminAPIError.invalidAPIKey(let reported) = error { return reported == status }
            return false
        }
    }

    @Test func missingKeyThrowsWithoutNetwork() async throws {
        let clock = VirtualClock()
        let transport = MockTransport { _, _ in .json("[]") }
        let client = makeClient(clock: clock, key: nil, transport: transport)

        await #expect {
            try await client.profileSettings()
        } throws: { error in
            if case GarminAPIError.missingAPIKey = error { return true }
            return false
        }
        #expect(transport.requests.isEmpty)
    }

    @Test func keyProvidersResolveInOrder() async throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString, isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: directory) }
        let file = directory.appendingPathComponent("key")
        try "file-key\n".write(to: file, atomically: true, encoding: .utf8)

        let environment = EnvironmentAPIKeyProvider(variable: "KEY", environment: { ["KEY": " env-key "] })
        let emptyEnvironment = EnvironmentAPIKeyProvider(variable: "KEY", environment: { [:] })
        let fileProvider = FileAPIKeyProvider(url: file)
        let missingFile = FileAPIKeyProvider(url: directory.appendingPathComponent("missing"))

        #expect(try await ChainedAPIKeyProvider([environment, fileProvider]).apiKey() == "env-key")
        #expect(try await ChainedAPIKeyProvider([emptyEnvironment, fileProvider]).apiKey() == "file-key")
        #expect(try await ChainedAPIKeyProvider([emptyEnvironment, missingFile]).apiKey() == nil)
    }

    @Test func jwtWithoutExpiryFallsBackToOneDay() async throws {
        let clock = VirtualClock()
        let header = Data(#"{"alg":"none"}"#.utf8).base64EncodedString().replacingOccurrences(of: "=", with: "")
        let payload = Data(#"{"sub":"x"}"#.utf8).base64EncodedString().replacingOccurrences(of: "=", with: "")
        let transport = MockTransport { _, _ in .text("\(header).\(payload).sig") }
        let client = makeClient(clock: clock, transport: transport)

        let token = try await client.accessToken()

        #expect(token.expiresAt == clock.now.addingTimeInterval(86_400))
    }
}
