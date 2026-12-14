import Foundation

public enum GarminAPIError: Error, LocalizedError {
    case missingAPIKey
    case invalidAPIKey(status: Int)
    case unauthorized
    case rateLimited(retryAfter: TimeInterval?)
    case http(status: Int, body: String?)
    case decoding(underlying: any Error, body: String?)
    case invalidTokenResponse
    case transport(underlying: any Error)

    public var errorDescription: String? {
        switch self {
        case .missingAPIKey:
            return "No Garmin Personal API key was found."
        case .invalidAPIKey(let status):
            return "Garmin rejected the Personal API key (HTTP \(status)). It may be wrong, revoked or expired."
        case .unauthorized:
            return "Garmin rejected the access token even after refreshing it."
        case .rateLimited(let retryAfter):
            if let retryAfter {
                return "Garmin rate limit reached. Retry after \(Int(retryAfter.rounded(.up))) seconds."
            }
            return "Garmin rate limit reached."
        case .http(let status, let body):
            if let body, !body.isEmpty {
                return "Garmin returned HTTP \(status): \(body)"
            }
            return "Garmin returned HTTP \(status)."
        case .decoding(let underlying, _):
            return "Could not decode Garmin's response: \(underlying)"
        case .invalidTokenResponse:
            return "Garmin's token endpoint returned something that is not a JWT."
        case .transport(let underlying):
            return "Network error: \(underlying.localizedDescription)"
        }
    }

    public var statusCode: Int? {
        switch self {
        case .invalidAPIKey(let status), .http(let status, _):
            return status
        case .unauthorized:
            return 401
        case .rateLimited:
            return 429
        default:
            return nil
        }
    }
}
