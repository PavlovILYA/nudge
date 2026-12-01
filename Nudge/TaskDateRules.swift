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
