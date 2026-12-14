import Foundation
import Testing
@testable import GarminPersonalAPI

@Suite struct RetryTests {
    private func sequence(_ responses: [StubResponse], clock: VirtualClock) -> (MockTransport, Locked<Int>) {
        let calls = Locked(0)
        let transport = tokenThenData(clock: clock) { _ in
            let index = calls.withValue { value -> Int in
                value += 1
                return value - 1
            }
            return responses[min(index, responses.count - 1)]
        }
        return (transport, calls)
    }

    @Test func retryAfterSecondsIsHonored() async throws {
        let clock = VirtualClock()
        let (transport, calls) = sequence([
            StubResponse(status: 429, headers: ["Retry-After": "7"]),
            .json("[]"),
        ], clock: clock)
        let client = makeClient(clock: clock, transport: transport)

        _ = try await client.activityTypes()

        #expect(calls.current == 2)
        #expect(clock.sleeps == [7])
    }

    @Test func retryAfterHTTPDateIsHonored() async throws {
        let clock = VirtualClock()
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(identifier: "GMT")
        formatter.dateFormat = "EEE, dd MMM yyyy HH:mm:ss 'GMT'"
        let header = formatter.string(from: clock.now.addingTimeInterval(30))
        let (transport, _) = sequence([
            StubResponse(status: 429, headers: ["Retry-After": header]),
            .json("[]"),
        ], clock: clock)
        let client = makeClient(clock: clock, transport: transport)

        _ = try await client.activityTypes()

        #expect(clock.sleeps.count == 1)
        #expect(abs(clock.sleeps[0] - 30) < 1)
    }

    @Test func serverErrorsBackOffExponentially() async throws {
        let clock = VirtualClock()
        let (transport, calls) = sequence([
            StubResponse(status: 503),
            StubResponse(status: 502),
            .json("[]"),
        ], clock: clock)
        let client = makeClient(clock: clock, retryPolicy: RetryPolicy(baseDelay: 2, jitter: false), transport: transport)

        _ = try await client.activityTypes()

        #expect(calls.current == 3)
        #expect(clock.sleeps == [2, 4])
    }

    @Test func maxRetriesIsRespected() async throws {
        let clock = VirtualClock()
        let (transport, calls) = sequence([StubResponse(status: 500)], clock: clock)
        let client = makeClient(clock: clock, retryPolicy: RetryPolicy(maxRetries: 2, jitter: false), transport: transport)

        await #expect {
            try await client.activityTypes()
        } throws: { error in
            if case GarminAPIError.http(let status, _) = error { return status == 500 }
            return false
        }
        #expect(calls.current == 3)
    }

    @Test func persistentRateLimitThrowsRateLimited() async throws {
        let clock = VirtualClock()
        let (transport, calls) = sequence([StubResponse(status: 429, headers: ["Retry-After": "5"])], clock: clock)
        let client = makeClient(clock: clock, retryPolicy: RetryPolicy(maxRetries: 1, jitter: false), transport: transport)

        await #expect {
            try await client.activityTypes()
        } throws: { error in
            if case GarminAPIError.rateLimited(let retryAfter) = error { return retryAfter == 5 }
            return false
        }
        #expect(calls.current == 2)
    }

    @Test func longRetryAfterFailsFast() async throws {
        let clock = VirtualClock()
        let (transport, calls) = sequence([StubResponse(status: 429, headers: ["Retry-After": "3600"])], clock: clock)
        let client = makeClient(clock: clock, transport: transport)

        await #expect {
            try await client.activityTypes()
        } throws: { error in
            if case GarminAPIError.rateLimited(let retryAfter) = error { return retryAfter == 3600 }
            return false
        }
        #expect(calls.current == 1)
        #expect(clock.sleeps.isEmpty)
    }

    @Test func clientErrorsAreNotRetried() async throws {
        let clock = VirtualClock()
        let (transport, calls) = sequence([.json(#"{"message":"bad range"}"#, status: 400)], clock: clock)
        let client = makeClient(clock: clock, transport: transport)

        await #expect {
            try await client.activityTypes()
        } throws: { error in
            if case GarminAPIError.http(400, let body) = error { return body?.contains("bad range") == true }
            return false
        }
        #expect(calls.current == 1)
    }

    @Test func transientTransportErrorsAreRetried() async throws {
        let clock = VirtualClock()
        let calls = Locked(0)
        let transport = tokenThenData(clock: clock) { _ in .json("[]") }
        let flaky = MockTransport { request, index in
            if !isTokenRequest(request) {
                let call = calls.withValue { value -> Int in
                    value += 1
                    return value
                }
                if call == 1 {
                    throw URLError(.networkConnectionLost)
                }
            }
            let (data, response) = try await transport.send(request)
            return StubResponse(status: response.statusCode, body: data, headers: [:])
        }
        let client = makeClient(clock: clock, transport: flaky)

        _ = try await client.activityTypes()

        #expect(calls.current == 2)
        #expect(clock.sleeps == [1])
    }

    @Test func nonRetryableTransportErrorIsWrapped() async throws {
        let clock = VirtualClock()
        let transport = MockTransport { _, _ in throw URLError(.badURL) }
        let client = makeClient(clock: clock, transport: transport)

        await #expect {
            try await client.accessToken()
        } throws: { error in
            if case GarminAPIError.transport(let underlying) = error { return (underlying as? URLError)?.code == .badURL }
            return false
        }
        #expect(transport.requests.count == 1)
    }

    @Test func backoffIsCappedAndJittered() {
        let policy = RetryPolicy(baseDelay: 1, maxDelay: 10, jitter: true)
        #expect(policy.backoff(forRetry: 1, random: 1) == 1)
        #expect(policy.backoff(forRetry: 3, random: 1) == 4)
        #expect(policy.backoff(forRetry: 10, random: 1) == 10)
        #expect(policy.backoff(forRetry: 10, random: 0) == 5)
    }
}

@Suite struct RateLimiterTests {
    @Test func requestsAreSpacedByMinimumInterval() async throws {
        let clock = VirtualClock()
        let limiter = RateLimiter(minInterval: 1.5, timing: clock.timing)

        try await limiter.acquire()
        try await limiter.acquire()
        try await limiter.acquire()

        #expect(clock.sleeps == [1.5, 1.5])
    }

    @Test func idleTimeIsNotAccumulated() async throws {
        let clock = VirtualClock()
        let limiter = RateLimiter(minInterval: 1, timing: clock.timing)

        try await limiter.acquire()
        clock.advance(by: 10)
        try await limiter.acquire()
        try await limiter.acquire()

        #expect(clock.sleeps == [1])
    }

    @Test func clientThrottlesDataRequests() async throws {
        let clock = VirtualClock()
        let transport = tokenThenData(clock: clock) { _ in .json("[]") }
        let client = makeClient(clock: clock, minRequestInterval: 2, transport: transport)

        _ = try await client.activityTypes()
        _ = try await client.activityTypes()

        #expect(clock.sleeps == [2, 2])
    }
}
