import Foundation

enum TaskDatePrecision: String, Codable, Sendable {
    case none, day, time
}

/// Date-only deadlines use local calendar days, including daylight saving transitions.
enum TaskDateRules {
    static func normalized(_ date: Date?, precision: TaskDatePrecision, timeZone: TimeZone = .current) -> Date? {
        guard let date, precision != .none else { return nil }
        guard precision == .day, date.timeIntervalSince1970.isFinite else { return date }
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = timeZone
        return calendar.startOfDay(for: date)
    }

    static func dayLabel(_ date: Date, zoneID: String?) -> String {
        var style = Date.FormatStyle.dateTime.month().day()
        style.timeZone = zoneID.flatMap(TimeZone.init(identifier:)) ?? .current
        return date.formatted(style)
    }

    static func wallTime(on day: Date, hour: Int, minute: Int, calendar: Calendar) -> Date? {
        let first = calendar.date(bySettingHour: hour, minute: minute, second: 0, of: day, matchingPolicy: .strict, repeatedTimePolicy: .first)
        let last = calendar.date(bySettingHour: hour, minute: minute, second: 0, of: day, matchingPolicy: .strict, repeatedTimePolicy: .last)
        guard let first, first == last, calendar.isDate(first, inSameDayAs: day), calendar.component(.hour, from: first) == hour,
              calendar.component(.minute, from: first) == minute else { return nil }
        return first
    }

    static func validate(date: Date?, precision: TaskDatePrecision, alarmEnabled: Bool, now: Date, timeZone: TimeZone = .current) throws {
        guard (date == nil) == (precision == .none), date?.timeIntervalSince1970.isFinite != false,
              !alarmEnabled || precision == .time else { throw Reminder.ValidationError.pastDate }
        guard let date else { return }
        if precision == .day {
            guard normalized(date, precision: .day, timeZone: timeZone)! >= normalized(now, precision: .day, timeZone: timeZone)! else { throw Reminder.ValidationError.pastDate }
        } else if date <= now { throw Reminder.ValidationError.pastDate }
    }

    static func defaults(date: Date?, precision: TaskDatePrecision, alarm: Bool? = nil, calendar: Bool? = nil, calendarAvailable: Bool) -> (alarm: Bool, calendar: Bool) {
        guard date != nil, precision != .none else { return (alarm ?? false, false) }
        return (alarm ?? (precision == .time), calendar ?? calendarAvailable)
    }
}
