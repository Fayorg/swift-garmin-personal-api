import Foundation

public struct CalendarDate: Sendable, Hashable, Comparable, Strideable, Codable, LosslessStringConvertible {
    public let year: Int
    public let month: Int
    public let day: Int

    public init?(year: Int, month: Int, day: Int) {
        guard (1...9999).contains(year), (1...12).contains(month), day >= 1,
              day <= CalendarDate.daysInMonth(year: year, month: month)
        else {
            return nil
        }
        self.year = year
        self.month = month
        self.day = day
    }

    public init?(_ description: String) {
        let text = description.trimmingCharacters(in: .whitespaces)
        guard text.count >= 10 else {
            return nil
        }
        let head = text.prefix(10)
        if text.count > 10 {
            let next = text[text.index(text.startIndex, offsetBy: 10)]
            guard next == "T" || next == " " else {
                return nil
            }
        }
        let parts = head.split(separator: "-", omittingEmptySubsequences: false)
        guard parts.count == 3, parts[0].count == 4, parts[1].count == 2, parts[2].count == 2,
              let year = Int(parts[0]), let month = Int(parts[1]), let day = Int(parts[2])
        else {
            return nil
        }
        self.init(year: year, month: month, day: day)
    }

    public init(_ date: Date, in timeZone: TimeZone = .current) {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        let components = calendar.dateComponents([.year, .month, .day], from: date)
        self.init(dayNumber: CalendarDate.dayNumber(year: components.year!, month: components.month!, day: components.day!))
    }

    public static func today(in timeZone: TimeZone = .current) -> CalendarDate {
        CalendarDate(Date(), in: timeZone)
    }

    public func startOfDay(in timeZone: TimeZone = .current) -> Date {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        return calendar.date(from: DateComponents(year: year, month: month, day: day))!
    }

    public func adding(days: Int) -> CalendarDate {
        CalendarDate(dayNumber: dayNumber + days)
    }

    public var description: String {
        String(format: "%04d-%02d-%02d", year, month, day)
    }

    public var weekday: Int {
        let value = (dayNumber + 4) % 7
        return (value < 0 ? value + 7 : value) + 1
    }

    public static func < (lhs: CalendarDate, rhs: CalendarDate) -> Bool {
        (lhs.year, lhs.month, lhs.day) < (rhs.year, rhs.month, rhs.day)
    }

    public func distance(to other: CalendarDate) -> Int {
        other.dayNumber - dayNumber
    }

    public func advanced(by days: Int) -> CalendarDate {
        adding(days: days)
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        let text = try container.decode(String.self)
        guard let value = CalendarDate(text) else {
            throw DecodingError.dataCorruptedError(in: container, debugDescription: "Invalid calendar date: \(text)")
        }
        self = value
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(description)
    }

    var dayNumber: Int {
        CalendarDate.dayNumber(year: year, month: month, day: day)
    }

    init(dayNumber: Int) {
        let z = dayNumber + 719_468
        let era = (z >= 0 ? z : z - 146_096) / 146_097
        let doe = z - era * 146_097
        let yoe = (doe - doe / 1460 + doe / 36524 - doe / 146_096) / 365
        let doy = doe - (365 * yoe + yoe / 4 - yoe / 100)
        let mp = (5 * doy + 2) / 153
        let day = doy - (153 * mp + 2) / 5 + 1
        let month = mp < 10 ? mp + 3 : mp - 9
        let year = yoe + era * 400 + (month <= 2 ? 1 : 0)
        self.year = year
        self.month = month
        self.day = day
    }

    static func dayNumber(year: Int, month: Int, day: Int) -> Int {
        let y = month <= 2 ? year - 1 : year
        let era = (y >= 0 ? y : y - 399) / 400
        let yoe = y - era * 400
        let mp = (month + 9) % 12
        let doy = (153 * mp + 2) / 5 + day - 1
        let doe = yoe * 365 + yoe / 4 - yoe / 100 + doy
        return era * 146_097 + doe - 719_468
    }

    static func daysInMonth(year: Int, month: Int) -> Int {
        switch month {
        case 2:
            let leap = (year % 4 == 0 && year % 100 != 0) || year % 400 == 0
            return leap ? 29 : 28
        case 4, 6, 9, 11:
            return 30
        default:
            return 31
        }
    }
}

extension ClosedRange where Bound == CalendarDate {
    public var dayCount: Int {
        lowerBound.distance(to: upperBound) + 1
    }

    public func chunked(maxDays: Int) -> [ClosedRange<CalendarDate>] {
        precondition(maxDays > 0, "maxDays must be positive")
        var chunks: [ClosedRange<CalendarDate>] = []
        var start = lowerBound
        while start <= upperBound {
            let end = Swift.min(start.adding(days: maxDays - 1), upperBound)
            chunks.append(start...end)
            start = end.adding(days: 1)
        }
        return chunks
    }

    public func chunkedBackwards(maxDays: Int) -> [ClosedRange<CalendarDate>] {
        precondition(maxDays > 0, "maxDays must be positive")
        var chunks: [ClosedRange<CalendarDate>] = []
        var end = upperBound
        while end >= lowerBound {
            let start = Swift.max(end.adding(days: -(maxDays - 1)), lowerBound)
            chunks.append(start...end)
            end = start.adding(days: -1)
        }
        return chunks
    }
}

extension Date {
    public init(epochMilliseconds: Double) {
        self.init(timeIntervalSince1970: epochMilliseconds / 1000)
    }

    public var epochMilliseconds: Double {
        (timeIntervalSince1970 * 1000).rounded()
    }
}
