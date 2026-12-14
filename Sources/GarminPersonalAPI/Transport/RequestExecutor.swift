import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

struct ExecutedResponse: Sendable {
    let data: Data
    let response: HTTPURLResponse
    let headers: [String: String]
    let retryAfter: TimeInterval?
}

final class RequestExecutor: Sendable {
    let transport: any HTTPTransport
    let retryPolicy: RetryPolicy
    let rateLimiter: RateLimiter
    let timing: Timing
    let metricsHandler: (@Sendable (RequestMetrics) -> Void)?

    init(
        transport: any HTTPTransport,
        retryPolicy: RetryPolicy,
        minRequestInterval: TimeInterval,
        timing: Timing,
        metricsHandler: (@Sendable (RequestMetrics) -> Void)?
    ) {
        self.transport = transport
        self.retryPolicy = retryPolicy
        self.rateLimiter = RateLimiter(minInterval: minRequestInterval, timing: timing)
        self.timing = timing
        self.metricsHandler = metricsHandler
    }

    func perform(_ request: URLRequest, path: String) async throws -> ExecutedResponse {
        var retry = 0
        while true {
            try Task.checkCancellation()
            try await rateLimiter.acquire()
            let started = timing.uptime()
            let data: Data
            let response: HTTPURLResponse
            do {
                (data, response) = try await transport.send(request)
            } catch {
                let duration = timing.uptime() - started
                report(request, path: path, status: nil, bytes: 0, duration: duration, attempt: retry + 1, headers: [:], error: error)
                if let urlError = error as? URLError, urlError.code == .cancelled {
                    throw CancellationError()
                }
                if error is CancellationError {
                    throw error
                }
                if retry < retryPolicy.maxRetries, retryPolicy.isRetryable(error) {
                    retry += 1
                    try await timing.sleep(retryPolicy.backoff(forRetry: retry, random: timing.random()))
                    continue
                }
                throw GarminAPIError.transport(underlying: error)
            }
            let headers = response.normalizedHeaders
            let duration = timing.uptime() - started
            report(request, path: path, status: response.statusCode, bytes: data.count, duration: duration, attempt: retry + 1, headers: headers, error: nil)

            let status = response.statusCode
            let retryAfter = RetryPolicy.retryAfter(from: headers, now: timing.now())
            guard retryPolicy.retryableStatuses.contains(status), retry < retryPolicy.maxRetries else {
                return ExecutedResponse(data: data, response: response, headers: headers, retryAfter: retryAfter)
            }
            if let retryAfter, retryAfter > retryPolicy.maxRetryAfter {
                return ExecutedResponse(data: data, response: response, headers: headers, retryAfter: retryAfter)
            }
            retry += 1
            let delay = retryAfter ?? retryPolicy.backoff(forRetry: retry, random: timing.random())
            if status == 429 {
                await rateLimiter.pushBack(by: delay)
            } else {
                try await timing.sleep(delay)
            }
        }
    }

    private func report(
        _ request: URLRequest,
        path: String,
        status: Int?,
        bytes: Int,
        duration: TimeInterval,
        attempt: Int,
        headers: [String: String],
        error: (any Error)?
    ) {
        guard let metricsHandler else {
            return
        }
        metricsHandler(
            RequestMetrics(
                method: request.httpMethod ?? "GET",
                path: path,
                status: status,
                bytes: bytes,
                duration: duration,
                attempt: attempt,
                headers: headers,
                error: error.map { String(describing: $0) }
            )
        )
    }
}
