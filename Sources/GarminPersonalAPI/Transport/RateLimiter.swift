import Foundation

struct Timing: Sendable {
    var now: @Sendable () -> Date
    var uptime: @Sendable () -> TimeInterval
    var sleep: @Sendable (TimeInterval) async throws -> Void
    var random: @Sendable () -> Double

    static let live = Timing(
        now: { Date() },
        uptime: { ProcessInfo.processInfo.systemUptime },
        sleep: { seconds in
            guard seconds > 0 else { return }
            try await Task.sleep(nanoseconds: UInt64(seconds * 1_000_000_000))
        },
        random: { Double.random(in: 0...1) }
    )
}

actor RateLimiter {
    private let minInterval: TimeInterval
    private let timing: Timing
    private var nextSlot: TimeInterval?

    init(minInterval: TimeInterval, timing: Timing) {
        self.minInterval = max(0, minInterval)
        self.timing = timing
    }

    func acquire() async throws {
        let now = timing.uptime()
        let slot = max(now, nextSlot ?? now)
        nextSlot = slot + minInterval
        let wait = slot - now
        if wait > 0 {
            try await timing.sleep(wait)
        }
    }

    func pushBack(by delay: TimeInterval) {
        let now = timing.uptime()
        nextSlot = max(nextSlot ?? now, now + delay)
    }
}
