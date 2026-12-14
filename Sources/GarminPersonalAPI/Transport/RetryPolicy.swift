import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

public struct RetryPolicy: Sendable, Hashable {
    public var maxRetries: Int
    public var baseDelay: TimeInterval
    public var maxDelay: TimeInterval
    public var maxRetryAfter: TimeInterval
    public var jitter: Bool
    public var retryableStatuses: Set<Int>

    public init(
        maxRetries: Int = 3,
        baseDelay: TimeInterval = 1,
        maxDelay: TimeInterval = 60,
        maxRetryAfter: TimeInterval = 120,
        jitter: Bool = true,
        retryableStatuses: Set<Int> = [429, 500, 502, 503, 504]
    ) {
        self.maxRetries = maxRetries
        self.baseDelay = baseDelay
        self.maxDelay = maxDelay
        self.maxRetryAfter = maxRetryAfter
        self.jitter = jitter
        self.retryableStatuses = retryableStatuses
    }

    public static let none = RetryPolicy(maxRetries: 0)

    func backoff(forRetry retry: Int, random: Double) -> TimeInterval {
        let exponential = baseDelay * pow(2, Double(max(0, retry - 1)))
        let capped = min(maxDelay, exponential)
        return jitter ? capped * (0.5 + 0.5 * random) : capped
    }

    func isRetryable(_ error: any Error) -> Bool {
        guard let urlError = error as? URLError else {
            return false
        }
        switch urlError.code {
        case .timedOut, .networkConnectionLost, .cannotConnectToHost, .dnsLookupFailed, .cannotFindHost:
            return true
        default:
            return false
        }
    }

    static func retryAfter(from headers: [String: String], now: Date) -> TimeInterval? {
        guard let value = headers["retry-after"]?.trimmingCharacters(in: .whitespaces), !value.isEmpty else {
            return nil
        }
        if let seconds = Double(value) {
            return max(0, seconds)
        }
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(identifier: "GMT")
        formatter.dateFormat = "EEE, dd MMM yyyy HH:mm:ss zzz"
        if let date = formatter.date(from: value) {
            return max(0, date.timeIntervalSince(now))
        }
        return nil
    }
}
