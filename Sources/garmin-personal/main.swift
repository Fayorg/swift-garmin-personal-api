import Foundation
import GarminPersonalAPI

let usage = """
garmin-personal \(GarminPersonalAPIClient.version): probe the Garmin Connect Personal API

USAGE
  garmin-personal token [options]
  garmin-personal get <path> [--query name=value]... [--out FILE] [options]
  garmin-personal probe [--date YYYY-MM-DD] [--days N] [--history-years N] [--interval SECONDS] [--no-ranges] [--no-history] [--verbose] [options]

OPTIONS
  --key-file PATH   Read the API key from PATH instead of $GARMIN_PERSONAL_API_KEY or ~/.config/garmin/connect-personal-api-key
  --china           Use https://personal.connectapi.garmin.cn
  --interval S      Minimum seconds between requests (default 1)
  --no-token-cache  Do not reuse the access token cached in ~/.config/garmin/connect-personal-api-token.json

The API key and access tokens are never printed.
"""

func runToken(_ arguments: Arguments) async throws {
    let client = GarminPersonalAPIClient(apiKeyProvider: arguments.keyProvider(), configuration: arguments.configuration(), tokenStore: arguments.tokenStore())
    let token = try await client.accessToken()
    let formatter = ISO8601DateFormatter()
    Console.out("Token exchange OK")
    Console.out("Expires: \(formatter.string(from: token.expiresAt)) (in \(Console.duration(token.remainingLifetime())))")
}

func runGet(_ arguments: Arguments) async throws {
    guard arguments.positionals.count >= 2 else {
        throw CLIError("get needs a path, e.g. garmin-personal get /userprofile-service/userprofile/settings")
    }
    var path = arguments.positionals[1]
    var query: [URLQueryItem] = []
    if let questionMark = path.firstIndex(of: "?") {
        let rawQuery = String(path[path.index(after: questionMark)...])
        path = String(path[..<questionMark])
        query += URLComponents(string: "?" + rawQuery)?.queryItems ?? []
    }
    for pair in arguments.values("--query") {
        guard let equals = pair.firstIndex(of: "=") else {
            throw CLIError("--query expects name=value, got \(pair)")
        }
        query.append(URLQueryItem(name: String(pair[..<equals]), value: String(pair[pair.index(after: equals)...])))
    }
    let interval = try arguments.double("--interval", default: 1)
    let client = GarminPersonalAPIClient(apiKeyProvider: arguments.keyProvider(), configuration: arguments.configuration(minRequestInterval: interval), tokenStore: arguments.tokenStore())
    let endpoint = Endpoint<JSONValue>.raw(path, query: query)
    let raw = try await client.sendRaw(endpoint)

    if let out = arguments.value("--out") {
        let url = URL(fileURLWithPath: (out as NSString).expandingTildeInPath)
        try raw.data.write(to: url)
        Console.err("HTTP \(raw.status), \(raw.data.count) bytes written to \(url.path)")
        return
    }
    if raw.isEmpty {
        Console.err("HTTP \(raw.status), empty body")
        return
    }
    if let json = try? JSONValue(data: raw.data), let pretty = try? json.data(prettyPrinted: true) {
        Console.out(String(decoding: pretty, as: UTF8.self))
    } else if let text = raw.bodyText, !text.contains("\u{0}") {
        Console.out(text)
    } else {
        Console.err("HTTP \(raw.status), \(raw.data.count) bytes of binary data (use --out FILE to save)")
    }
}

let rawArguments = Array(CommandLine.arguments.dropFirst())
do {
    let arguments = try Arguments(rawArguments)
    let command = arguments.positionals.first ?? "help"
    if arguments.flag("--help") || arguments.flag("-h") || command == "help" {
        Console.out(usage)
        exit(0)
    }
    switch command {
    case "token":
        try await runToken(arguments)
    case "get":
        try await runGet(arguments)
    case "probe":
        try await Probe(arguments: arguments).run()
    default:
        throw CLIError("Unknown command \(command). Run garmin-personal help.")
    }
} catch let error as GarminAPIError {
    Console.err("error: \(error.localizedDescription)")
    if case .missingAPIKey = error {
        Console.err("Put the key in ~/.config/garmin/connect-personal-api-key (chmod 600), set GARMIN_PERSONAL_API_KEY, or pass --key-file.")
    }
    exit(1)
} catch {
    Console.err("error: \(error)")
    exit(1)
}
