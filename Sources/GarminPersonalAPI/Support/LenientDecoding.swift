import Foundation

protocol LenientCoercible {
    static func coerce(from value: JSONValue) -> Self?
}

extension Int: LenientCoercible {
    static func coerce(from value: JSONValue) -> Int? {
        switch value {
        case .number(let number):
            return number.rounded() == number ? Int(exactly: number) : nil
        case .string(let string):
            let trimmed = string.trimmingCharacters(in: .whitespaces)
            if let int = Int(trimmed) {
                return int
            }
            if let number = Double(trimmed), number.rounded() == number {
                return Int(exactly: number)
            }
            return nil
        default:
            return nil
        }
    }
}

extension Double: LenientCoercible {
    static func coerce(from value: JSONValue) -> Double? {
        switch value {
        case .number(let number):
            return number
        case .string(let string):
            return Double(string.trimmingCharacters(in: .whitespaces))
        default:
            return nil
        }
    }
}

extension String: LenientCoercible {
    static func coerce(from value: JSONValue) -> String? {
        switch value {
        case .string(let string):
            return string
        case .number(let number):
            if number.rounded() == number, let int = Int64(exactly: number) {
                return String(int)
            }
            return String(number)
        case .bool(let bool):
            return bool ? "true" : "false"
        default:
            return nil
        }
    }
}

extension Bool: LenientCoercible {
    static func coerce(from value: JSONValue) -> Bool? {
        switch value {
        case .bool(let bool):
            return bool
        case .number(let number):
            if number == 0 { return false }
            if number == 1 { return true }
            return nil
        case .string(let string):
            switch string.lowercased() {
            case "true", "1", "yes": return true
            case "false", "0", "no": return false
            default: return nil
            }
        default:
            return nil
        }
    }
}

struct Lenient<Value: Decodable>: Decodable {
    let value: Value?

    init(from decoder: any Decoder) {
        guard let container = try? decoder.singleValueContainer(), !container.decodeNil() else {
            value = nil
            return
        }
        if let direct = try? container.decode(Value.self) {
            value = direct
            return
        }
        if let coercible = Value.self as? any LenientCoercible.Type, let raw = try? container.decode(JSONValue.self) {
            value = coercible.coerce(from: raw) as? Value
            return
        }
        value = nil
    }
}

extension KeyedDecodingContainer {
    func lenient<Value: Decodable>(_ type: Value.Type, forKey key: Key) -> Value? {
        guard let box = try? decodeIfPresent(Lenient<Value>.self, forKey: key) else {
            return nil
        }
        return box.value
    }

    func lenientArray<Element: Decodable>(_ type: Element.Type, forKey key: Key) -> [Element]? {
        guard let boxes = try? decodeIfPresent([Lenient<Element>].self, forKey: key) else {
            return nil
        }
        return boxes.compactMap(\.value)
    }

    func lenientDictionary<Value: Decodable>(_ type: Value.Type, forKey key: Key) -> [String: Value]? {
        guard let boxes = try? decodeIfPresent([String: Lenient<Value>].self, forKey: key) else {
            return nil
        }
        return boxes.compactMapValues(\.value)
    }
}

enum ScalarFallback {
    static func scalar(from decoder: any Decoder) -> JSONValue? {
        guard let container = try? decoder.singleValueContainer(),
              let value = try? container.decode(JSONValue.self)
        else {
            return nil
        }
        switch value {
        case .string, .number:
            return value
        default:
            return nil
        }
    }
}

extension LocalTime {
    init(scalarFallback value: JSONValue) {
        self.init()
        guard let text = String.coerce(from: value) else {
            return
        }
        let parts = text.split(separator: ":")
        guard parts.count >= 2, let hour = Int(parts[0]), let minute = Int(parts[1]) else {
            return
        }
        self.hour = hour
        self.minute = minute
        if parts.count >= 3 {
            let secondParts = parts[2].split(separator: ".", maxSplits: 1)
            second = Int(secondParts[0])
            if secondParts.count == 2 {
                let digits = String(secondParts[1].prefix(9))
                let padded = digits.padding(toLength: 9, withPad: "0", startingAt: 0)
                nano = Int(padded)
            } else {
                nano = 0
            }
        } else {
            second = 0
            nano = 0
        }
    }
}

extension ConnectDate {
    init(scalarFallback value: JSONValue) {
        self.init()
        guard let text = String.coerce(from: value) else {
            return
        }
        if CalendarDate(text) != nil, text.count == 10 {
            localDate = text
        } else {
            date = text
        }
    }
}

extension ConnectTimestamp {
    init(scalarFallback value: JSONValue) {
        self.init()
        guard let text = String.coerce(from: value) else {
            return
        }
        if CalendarDate(text) != nil, text.count == 10 {
            localDate = text
        } else {
            date = text
        }
    }
}
