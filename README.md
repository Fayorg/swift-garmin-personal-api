# swift-garmin-personal-api

An unofficial Swift client for the [Garmin Connect Personal API](https://developer.garmin.com/gc-developer-program/personal/), the read-only API Garmin offers for personal, non-commercial access to your own Garmin Connect data.

This project is not affiliated with, endorsed by, or supported by Garmin. "Garmin" and "Garmin Connect" are trademarks of Garmin Ltd. or its subsidiaries. Use of the API is subject to Garmin's terms.

- Covers all 28 endpoints of the Personal API (activities, sleep, HRV, weight, stress, body battery, nutrition, VO2 max, profile, and more)
- Typed `Codable` models for all 112 schemas, with lenient decoding so one odd field never fails a whole response
- Raw access to every response for archiving
- API-key-to-token exchange with caching, single-flight refresh and a pluggable token store
- Client-side throttling, retries with backoff for 429 and 5xx, and `Retry-After` support
- `GarminFIT`, a decoder for the original FIT files behind each activity
- No third-party dependencies, Swift 6 strict concurrency

## Requirements

- Swift 6.0+
- macOS 14+ or iOS 17+

## Installation

```swift
dependencies: [
    .package(url: "https://github.com/Fayorg/swift-garmin-personal-api.git", from: "0.2.0"),
],
targets: [
    .target(name: "MyApp", dependencies: [
        .product(name: "GarminPersonalAPI", package: "swift-garmin-personal-api"),
        .product(name: "GarminFIT", package: "swift-garmin-personal-api"),
    ]),
]
```

`GarminFIT` does not depend on `GarminPersonalAPI`; add only the products you use.

## Getting an API key

Create a key at [connect.garmin.com/app/settings/personalApiToken](https://connect.garmin.com/app/settings/personalApiToken). Garmin shows it once; keys expire after 30, 90, 180 or 365 days.

By default the client looks for the key in this order:

1. the `GARMIN_PERSONAL_API_KEY` environment variable
2. the file `~/.config/garmin/connect-personal-api-key` (the same location Garmin's Python client uses; keep it `chmod 600`)

You can also pass any `APIKeyProvider`, for example one backed by the Keychain.

## Usage

```swift
import GarminPersonalAPI

let client = GarminPersonalAPIClient()

let today = CalendarDate.today()
let lastWeek = today.adding(days: -6)

let sleep = try await client.sleepSummaries(from: lastWeek, to: today)
for night in sleep {
    print(night.calendarDate ?? "?", night.sleepTimeSeconds ?? 0, night.sleepScores?["overall"]?.value ?? 0)
}

let weights = try await client.weightRange(from: lastWeek, to: today, includeAll: true)
let hrv = try await client.hrvDaily(from: lastWeek, to: today)

for try await activity in client.allActivities(from: lastWeek, to: today) {
    print(activity.activityName ?? "", activity.summarizedExerciseSets?.count ?? 0)
}
```

### Endpoints and raw responses

Every endpoint is described by an `Endpoint<Response>` value. `send` decodes it, `sendRaw` returns the exact bytes, status and headers, which is useful when you want to store Garmin's original JSON:

```swift
let raw = try await client.sendRaw(.sleepSummaries(from: lastWeek, to: today))
try raw.data.write(to: archiveURL)
let typed = try Endpoint<[DailySleepDTO]>.sleepSummaries(from: lastWeek, to: today).decode(raw)

let anything = try await client.send(.raw("/userprofile-service/userprofile/settings"))
```

Endpoints that answer `204 No Content` (HRV) return `nil`; array endpoints return `[]`.

### Configuration

```swift
let client = GarminPersonalAPIClient(
    apiKeyProvider: .key(myKey),
    configuration: .init(
        baseURL: GarminPersonalAPIClient.Configuration.chinaBaseURL,
        minRequestInterval: 2,
        retryPolicy: RetryPolicy(maxRetries: 5, maxRetryAfter: 300),
        metricsHandler: { metrics in print(metrics.path, metrics.status ?? 0) }
    ),
    tokenStore: myKeychainTokenStore
)
```

Access tokens last up to 24 hours. The client reuses a cached token while it has more than an hour left, exchanges the key again otherwise, and refreshes once if a request comes back `401`.

### Errors

All failures are `GarminAPIError`: `.missingAPIKey`, `.invalidAPIKey`, `.unauthorized`, `.rateLimited(retryAfter:)`, `.http(status:body:)`, `.decoding(underlying:body:)`, `.invalidTokenResponse` and `.transport(underlying:)`.

## Command-line tool

The package includes `garmin-personal`, a small tool for exploring the API with your own key. It never prints the key or the access token.

```sh
swift run garmin-personal token
swift run garmin-personal get /sleep-service/sleep/dailySleepSummariesByDate --query startDate=2026-12-01 --query endDate=2026-12-07
swift run garmin-personal probe --days 7
```

The tool caches the access token in `~/.config/garmin/connect-personal-api-token.json` (mode 600) so repeated calls don't exchange the key every time. Pass `--no-token-cache` to skip it. Library users can do the same with `FileTokenStore`.

`probe` calls every endpoint once and reports status, size, latency and any fields the models could not represent. It also measures the largest date range each range endpoint accepts, walks back to find how much history is available, and reports rate-limit responses and headers.

## Models

The models in `Sources/GarminPersonalAPI/Models/Generated` and the test fixtures are generated from Garmin's OpenAPI document by `Scripts/generate_models.py`. The OpenAPI document itself is not included in this repository. To regenerate:

1. Download the JavaScript bundle `component---src-pages-gc-developer-program-personal-swagger-docs-js-*.js` from Garmin's [Personal API swagger docs page](https://developer.garmin.com/gc-developer-program/personal/swagger-docs/).
2. `python3 -I Scripts/extract_openapi_spec.py <bundle.js> openapi/garmin-personal-api.json`
3. `python3 -I Scripts/generate_models.py`

Every model property is optional. Decoding is lenient: integral doubles decode as `Int`, numeric strings as numbers, numbers as `String`, values of the wrong type become `nil`, and invalid array elements are dropped.

## FIT files

The activity file endpoint returns a ZIP holding the original FIT file the device recorded. It has everything the JSON summary leaves out: every lap, set and length, events, devices and sensors, and second-by-second records. `GarminFIT` decodes it.

```swift
import GarminFIT
import GarminPersonalAPI

let file = try FITFile(zip: try await client.downloadActivityFile(id: activityID))
for lap in file.messages("lap") {
    print(lap["start_time"]?.dateValue, lap["total_distance"]?.doubleValue, lap["avg_heart_rate"]?.intValue)
}
let heartRates = file.messages("record").compactMap { $0["heart_rate"]?.intValue }
```

`FITFile(data:)` reads a bare `.fit` file. `FITFile(zip:)` accepts either.

The decoder handles both byte orders, compressed timestamps, developer fields (named from their field descriptions) and chained files. It applies Garmin's profile: scale and offset, units, enum names, subfields chosen by another field's value, components packed into one field, accumulated counters, timestamps as `Date` and positions in degrees. Invalid values are left out. Messages and fields missing from the profile keep their numbers (`field_7`). A wrong checksum or a truncated file is listed in `FITFile.issues` instead of failing, so a damaged file still returns what it can. `FITRawFile` gives the undecoded messages, and `FITWriter` builds small FIT files for tests.

### Garmin's profile

What each message and field means comes from `Profile.xlsx`, a spreadsheet in Garmin's FIT SDK. It lists every message, field, type, scale, unit and component. The spreadsheet is distributed by Garmin under its FIT Protocol License and is not included in this repository. `Sources/GarminFIT/Profile/Generated` is generated from it by `Scripts/generate_fit_profile.py`, currently from profile version 21.223. To regenerate, for example for a newer profile:

1. Get `Profile.xlsx` from [garmin/fit-sdk-tools](https://github.com/garmin/fit-sdk-tools) (stored with Git LFS, so use "Download raw file" or `git lfs`) or from the [FIT SDK](https://developer.garmin.com/fit/download/), and review Garmin's license.
2. Copy it to `fit-sdk/Profile.xlsx`. The `fit-sdk` folder is ignored by git.
3. `python3 -I Scripts/generate_fit_profile.py --version 21.223`, with the profile's version.

The script uses only the Python standard library. Types that hold bit flags, masks or ranges (`message_index`, `left_right_balance` and the like) decode as numbers rather than names.

## Observed behavior

The Personal API does not document rate limits, the maximum date range per request or how far back history goes. These notes come from `garmin-personal probe` runs against `personal.connectapi.garmin.com` in December 2026 and may change.

**Authentication.** The token endpoint returns the JWT as plain text. Tokens are valid for 24 hours. A wrong key gets `401`.

**Rate limits.** About 200 requests at one request per second produced no `429` and no rate-limit headers. Median latency was around 150 ms. The client still throttles to one request per second by default.

**Maximum date range per request.** Longer ranges return `400` with an empty `{}` body.

| Endpoint | Max days, inclusive |
|---|---|
| `steps`, `stress` | 28 |
| `hydration`, `bodyBatteryReports` | 31 |
| `sleepSummaries` | 32 |
| `weights` | 365 |
| `dailySummaries`, `weightRange`, `hrvDaily`, `maxMet`, `wellnessActivitySummaries`, `weightGoals` | 366 or more (largest range tested) |

**History depth.** Data was available back to the account's first device sync, about two and a half years for the account tested. No server-side cut-off was found.

**Activity search.** `limit` is not capped at 99: `limit=500` returned every activity in the range.

**Responses that differ from the spec.**

- `fitnessAge` returns a single object, not an array. The client returns `FitnessAgeDTO?`.
- HRV, fitness age and the women's health endpoints answer `204 No Content` when there is no data. The client returns `nil`.
- Sleep start and end timestamps are epoch milliseconds, not date-time strings.
- Weights are in grams. Weight entries include `samplePk` and `sourceType` (for example `MANUAL`).
- A few fields missing from the spec (`DailySleepDTO.retro`, `HydrationV2DTO.consumedInMl`, `VO2MaxDTO.sport` and `subSport`, `UserInfoDto.userPro`) are added through `Scripts/spec-overrides.json` when the models are generated.
- Strength activities include `summarizedExerciseSets`. `maxWeight` is `0` unless weights are recorded on the watch.
- The activity file endpoint returns a ZIP (`application/x-zip-compressed`) holding the original FIT file.

## License

MIT. See [LICENSE](LICENSE). The tables in `Sources/GarminFIT/Profile/Generated` are derived from Garmin's FIT SDK profile. FIT is a protocol of Garmin International, Inc.
