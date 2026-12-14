import Foundation
import Testing
@testable import GarminPersonalAPI

private let liveKeyAvailable = ProcessInfo.processInfo.environment[EnvironmentAPIKeyProvider.defaultVariable]?.isEmpty == false

@Suite(.enabled(if: liveKeyAvailable, "Set GARMIN_PERSONAL_API_KEY to run live tests"), .serialized)
struct LiveSmokeTests {
    @Test func profileSettingsAndSleepRange() async throws {
        let client = GarminPersonalAPIClient(apiKeyProvider: EnvironmentAPIKeyProvider())

        let token = try await client.accessToken()
        #expect(token.expiresAt > Date())

        _ = try await client.profileSettings()

        let today = CalendarDate.today()
        _ = try await client.sleepSummaries(from: today.adding(days: -6), to: today)
    }
}
