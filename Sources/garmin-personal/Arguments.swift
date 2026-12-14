import Foundation
import GarminPersonalAPI

struct CLIError: Error, CustomStringConvertible {
    let description: String

    init(_ description: String) {
        self.description = description
    }
}

struct Arguments {
    private(set) var positionals: [String] = []
    private var options: [String: [String]] = [:]
    private var flags: Set<String> = []

    static let flagNames: Set<String> = ["--china", "--verbose", "--help", "-h", "--no-history", "--no-ranges", "--no-token-cache"]

    init(_ raw: [String]) throws {
        var index = 0
        while index < raw.count {
            let argument = raw[index]
            if Self.flagNames.contains(argument) {
                flags.insert(argument)
                index += 1
            } else if argument.hasPrefix("--") {
                if let equals = argument.firstIndex(of: "=") {
                    let name = String(argument[..<equals])
                    let value = String(argument[argument.index(after: equals)...])
                    options[name, default: []].append(value)
                    index += 1
                } else {
                    guard index + 1 < raw.count else {
                        throw CLIError("Missing value for \(argument)")
                    }
                    options[argument, default: []].append(raw[index + 1])
                    index += 2
                }
            } else {
                positionals.append(argument)
                index += 1
            }
        }
    }

    func flag(_ name: String) -> Bool {
        flags.contains(name)
    }

    func value(_ name: String) -> String? {
        options[name]?.last
    }

    func values(_ name: String) -> [String] {
        options[name] ?? []
    }

    func int(_ name: String, default defaultValue: Int) throws -> Int {
        guard let text = value(name) else {
            return defaultValue
        }
        guard let number = Int(text), number > 0 else {
            throw CLIError("\(name) must be a positive integer")
        }
        return number
    }

    func double(_ name: String, default defaultValue: Double) throws -> Double {
        guard let text = value(name) else {
            return defaultValue
        }
        guard let number = Double(text), number >= 0 else {
            throw CLIError("\(name) must be a non-negative number")
        }
        return number
    }

    func date(_ name: String, default defaultValue: CalendarDate) throws -> CalendarDate {
        guard let text = value(name) else {
            return defaultValue
        }
        guard let date = CalendarDate(text) else {
            throw CLIError("\(name) must be a date in YYYY-MM-DD format")
        }
        return date
    }

    func keyProvider() -> any APIKeyProvider {
        if let path = value("--key-file") {
            let expanded = (path as NSString).expandingTildeInPath
            return FileAPIKeyProvider(url: URL(fileURLWithPath: expanded))
        }
        return .default
    }

    func tokenStore() -> any TokenStore {
        flag("--no-token-cache") ? InMemoryTokenStore() : FileTokenStore()
    }

    func configuration(minRequestInterval: TimeInterval = 1, metricsHandler: (@Sendable (RequestMetrics) -> Void)? = nil) -> GarminPersonalAPIClient.Configuration {
        GarminPersonalAPIClient.Configuration(
            baseURL: flag("--china") ? GarminPersonalAPIClient.Configuration.chinaBaseURL : GarminPersonalAPIClient.Configuration.globalBaseURL,
            minRequestInterval: minRequestInterval,
            metricsHandler: metricsHandler
        )
    }
}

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

enum Console {
    static func out(_ text: String = "") {
        FileHandle.standardOutput.write(Data((text + "\n").utf8))
    }

    static func err(_ text: String) {
        FileHandle.standardError.write(Data((text + "\n").utf8))
    }

    static func pad(_ text: String, _ width: Int) -> String {
        text.count >= width ? text : text + String(repeating: " ", count: width - text.count)
    }

    static func padLeft(_ text: String, _ width: Int) -> String {
        text.count >= width ? text : String(repeating: " ", count: width - text.count) + text
    }

    static func duration(_ seconds: TimeInterval) -> String {
        let total = Int(seconds.rounded())
        let days = total / 86_400
        let hours = (total % 86_400) / 3600
        let minutes = (total % 3600) / 60
        if days > 0 {
            return "\(days)d \(hours)h"
        }
        return "\(hours)h \(minutes)m"
    }
}
