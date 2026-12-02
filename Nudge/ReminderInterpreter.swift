import Foundation

struct InterpretationContext: Sendable {
    let now: Date
    var calendar: Calendar
    let timeZone: TimeZone
    let locale: Locale
    var defaultSoundID = AlarmSound.newReminderDefault.rawValue
    var calendarEnabled = false
    var calendarID: String?
}

struct ReminderDraft: Sendable, Equatable {
    var sourceText: String
    var title: String
    var date: Date?
    var warnings: [Warning]
    var alarmEnabled: Bool
    var recurrence: RecurrenceRule?
    private var precisionOverride: TaskDatePrecision?
    var datePrecision: TaskDatePrecision {
        get { date == nil ? .none : (precisionOverride ?? .time) }
        set { precisionOverride = newValue }
    }
    var calendarEnabled: Bool?
    var alarmPreference: Bool?
    var calendarPreference: Bool?
    var dateTimeZoneID: String?

    init(sourceText: String, title: String, date: Date?, warnings: [Warning], alarmEnabled: Bool? = nil, recurrence: RecurrenceRule? = nil, datePrecision: TaskDatePrecision? = nil, calendarEnabled: Bool? = nil, dateTimeZoneID: String? = nil, alarmPreference: Bool? = nil, calendarPreference: Bool? = nil) {
        self.sourceText = sourceText; self.title = title; self.date = date; self.warnings = warnings
        self.alarmEnabled = alarmEnabled ?? (date != nil && datePrecision != .day); self.recurrence = recurrence
        self.precisionOverride = datePrecision; self.calendarEnabled = calendarEnabled; self.dateTimeZoneID = dateTimeZoneID; self.alarmPreference = alarmPreference; self.calendarPreference = calendarPreference
    }

    enum Warning: String, Sendable {
        case missingDate, missingTime, ambiguous, invalidDate, pastDate, missingTitle, unsupportedRecurrence
    }
    func isCurrent(for text: String) -> Bool { sourceText == text.trimmingCharacters(in: .whitespacesAndNewlines) }
    func canCreate(now: Date, alarmEnabled: Bool) -> Bool {
        do { _ = try validated(now: now, alarmEnabled: alarmEnabled); return true }
        catch { return false }
    }
    enum ValidationError: Error { case title, date }
    func validated(now: Date, alarmEnabled: Bool? = nil) throws -> (title: String, date: Date?) {
        let title = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !title.isEmpty else { throw ValidationError.title }
        if precisionOverride != nil {
            try TaskDateRules.validate(date: date, precision: datePrecision, alarmEnabled: alarmEnabled ?? self.alarmEnabled, now: now, timeZone: dateTimeZoneID.flatMap(TimeZone.init(identifier:)) ?? .current)
            if datePrecision == .day && recurrence?.isElapsedInterval == true { throw ValidationError.date }
        }
        if alarmEnabled ?? self.alarmEnabled {
            guard let date, date.timeIntervalSince1970.isFinite, date > now else { throw ValidationError.date }
        } else if let date, !date.timeIntervalSince1970.isFinite { throw ValidationError.date }
        if let recurrence {
            try recurrence.validate()
            guard let date else { throw ValidationError.date }
            _ = try recurrence.first(anchor: date)
        }
        return (title, date)
    }
}

protocol ReminderInterpreter: Sendable {
    func interpret(text: String, context: InterpretationContext) async throws -> ReminderDraft
}

/// Deliberately bounded Russian grammar. No persistence, permissions or system scheduling.
struct RuleBasedInterpreter: ReminderInterpreter {
    private let numbers = ["ноль": 0, "один": 1, "одну": 1, "одного": 1, "два": 2, "две": 2,
        "три": 3, "четыре": 4, "пять": 5, "шесть": 6, "семь": 7, "восемь": 8, "девять": 9,
        "десять": 10, "одиннадцать": 11, "двенадцать": 12, "тринадцать": 13, "четырнадцать": 14,
        "пятнадцать": 15, "шестнадцать": 16, "семнадцать": 17, "восемнадцать": 18, "девятнадцать": 19,
        "двадцать": 20, "тридцать": 30, "сорок": 40, "пятьдесят": 50]
    private let months = ["января", "февраля", "марта", "апреля", "мая", "июня", "июля", "августа", "сентября", "октября", "ноября", "декабря"]
    private let weekdays = ["воскресенье", "понедельник", "вторник", "среду", "четверг", "пятницу", "субботу"]

    private var numberPattern: String {
        #"(?:\d{1,4}|(?:двадцать|тридцать|сорок|пятьдесят)(?:\s+(?:один|два|две|три|четыре|пять|шесть|семь|восемь|девять))?|"#
            + numbers.keys.filter { ($0 != "двадцать" && $0 != "тридцать" && $0 != "сорок" && $0 != "пятьдесят") }
                .sorted { $0.count > $1.count }.joined(separator: "|") + ")"
    }

    /// Repair only valid clock notation after a time preposition or as the entire input.
    /// Numbers inside identifiers, invalid clocks and additional digits are left untouched.
    static func normalizedTranscript(_ text: String) -> String {
        let pattern = #"(?<![\p{L}\p{N}_:/.-])((?:в|на)[ \t]+|^)([0-9]{1,2})[ \t]*:[ \t]*([0-9])[ \t]*([0-9])(?![\p{L}\p{N}_:/.-]|[ \t]+[0-9])"#
        let regex = try! NSRegularExpression(pattern: pattern, options: .caseInsensitive)
        var result = text
        for match in regex.matches(in: text, range: NSRange(text.startIndex..., in:text)).reversed() {
            guard let whole = Range(match.range, in:result), let original = Range(match.range, in:text),
                  let prefix = Range(match.range(at:1), in:text), let hours = Range(match.range(at:2), in:text),
                  let tens = Range(match.range(at:3), in:text), let units = Range(match.range(at:4), in:text),
                  let hour = Int(text[hours]), hour <= 23,
                  let minute = Int(String(text[tens]) + text[units]), minute <= 59 else { continue }
            // Without a preposition, accept only an isolated clock, never a numbered label.
            if text[prefix].isEmpty && !text[original.upperBound...].trimmingCharacters(in:.whitespacesAndNewlines).isEmpty { continue }
            result.replaceSubrange(whole, with:String(text[prefix]) + String(text[hours]) + ":" + String(text[tens]) + String(text[units]))
        }
        return result
    }

    func interpret(text: String, context: InterpretationContext) async throws -> ReminderDraft {
        let source = text.trimmingCharacters(in: .whitespacesAndNewlines)
        let phrase = replace(#"\s+"#, in: Self.normalizedTranscript(source), with: " ")
        var warnings: [ReminderDraft.Warning] = []
        var calendar = context.calendar
        calendar.timeZone = context.timeZone
        let recurrence = #"\b(?:кажд\p{L}*|ежедневно|еженедельно|по\s+(?:понедельникам|вторникам|средам|четвергам|пятницам|субботам|воскресеньям))\b"#
        if !matches(recurrence, phrase).isEmpty {
            return ReminderDraft(sourceText: source, title: cleanTitle(phrase, locale: context.locale), date: nil, warnings: [.unsupportedRecurrence])
        }
        let relativePattern = #"\bчерез\s+(?:("# + numberPattern + #")\s+(минут(?:у|ы)?|час(?:а|ов)?)|(час))\b"#
        let dayPattern = #"\b(послезавтра|завтра|сегодня)\b"#
        let weekdayPattern = #"\b(?:в|на)\s+("# + weekdays.joined(separator: "|") + #")\b"#
        let absolutePattern = #"\b(\d{1,2})\s+("# + months.joined(separator: "|") + #")(?:\s+(\d{4})(?:\s+года)?)?\b"#
        let timePattern = #"(?<![:\d])\b(?:(?:часов\s+)?(?:в|на)\s+("# + numberPattern + #")(?::(\d{2}))?|(\d{1,2}):(\d{2}))(?:\s+(утра|утром|вечера|вечером|дня|днем|днём|ночи|ночью))?\b(?!:)"#
        let relatives = matches(relativePattern, phrase)
        let days = matches(dayPattern, phrase)
        let weekdaysFound = matches(weekdayPattern, phrase)
        let absolutes = matches(absolutePattern, phrase)
        let times = matches(timePattern, phrase)
        let dateCount = relatives.count + days.count + weekdaysFound.count + absolutes.count
        var date: Date?
        var precision: TaskDatePrecision = .none
        if dateCount > 1 || times.count > 1 || (!relatives.isEmpty && !times.isEmpty) {
            warnings.append(.ambiguous)
        } else if let relative = relatives.first {
            let amount = capture(relative, 3, phrase) != nil ? 1 : number(capture(relative, 1, phrase) ?? "")
            let unit = capture(relative, 2, phrase) ?? "час"
            if let amount, amount > 0, amount <= 10000 {
                date = context.now.addingTimeInterval(Double(amount) * (unit.lowercased().hasPrefix("час") ? 3600 : 60))
            } else { warnings.append(.invalidDate) }
        } else {
            if dateCount == 0 && times.isEmpty { warnings.append(.missingDate) }
            if times.isEmpty { warnings.append(.missingTime) }
            if let time = times.first, dateCount <= 1 {
                let hourText = capture(time, 1, phrase) ?? capture(time, 3, phrase) ?? ""
                var hour = number(hourText)
                let minute = Int(capture(time, 2, phrase) ?? capture(time, 4, phrase) ?? "0") ?? -1
                let part = capture(time, 5, phrase)?.lowercased().replacingOccurrences(of: "ё", with: "е")
                if let h = hour, let part {
                    if h > 12 { hour = nil }
                    else if part.hasPrefix("вечер") { hour = h == 12 ? 0 : h + 12 }
                    else if part.hasPrefix("дн") { hour = h == 12 ? 12 : h + 12 }
                    else if part.hasPrefix("утр") { hour = h == 12 ? 0 : h }
                    else if h == 12 { hour = 0 }
                    else if h >= 6 { hour = nil; warnings.append(.ambiguous) }
                } else if Int(hourText) == nil, (hour ?? 24) < 13 {
                    hour = nil; warnings.append(.ambiguous)
                }
                if let hour, (0...23).contains(hour), (0...59).contains(minute) {
                    var day = calendar.startOfDay(for: context.now)
                    var rollWeek = false
                    let rollDay = dateCount == 0
                    if let match = days.first {
                        let name = capture(match, 1, phrase)?.lowercased()
                        let offset = name == "послезавтра" ? 2 : (name == "завтра" ? 1 : 0)
                        day = calendar.date(byAdding: .day, value: offset, to: day) ?? day
                    } else if let match = weekdaysFound.first,
                              let name = capture(match, 1, phrase)?.lowercased(), let index = weekdays.firstIndex(of: name) {
                        let offset = (index + 1 - calendar.component(.weekday, from: day) + 7) % 7
                        day = calendar.date(byAdding: .day, value: offset, to: day) ?? day
                        rollWeek = offset == 0
                    } else if let match = absolutes.first {
                        let d = Int(capture(match, 1, phrase) ?? "") ?? 0
                        let month = months.firstIndex(of: capture(match, 2, phrase)?.lowercased() ?? "").map { $0 + 1 } ?? 0
                        let year = Int(capture(match, 3, phrase) ?? "") ?? calendar.component(.year, from: day)
                        if let proposed = calendar.date(from: DateComponents(year: year, month: month, day: d)),
                           calendar.component(.month, from: proposed) == month, calendar.component(.day, from: proposed) == d {
                            day = proposed
                        } else { warnings.append(.invalidDate) }
                    }
                    if !warnings.contains(.invalidDate) {
                        date = TaskDateRules.wallTime(on: day, hour: hour, minute: minute, calendar: calendar)
                        if date == nil { warnings.append(.invalidDate) }
                        if let candidate = date, candidate <= context.now, rollWeek || rollDay {
                            day = calendar.date(byAdding: .day, value: rollWeek ? 7 : 1, to: day) ?? day
                            date = TaskDateRules.wallTime(on: day, hour: hour, minute: minute, calendar: calendar)
                        }
                    }
                } else if !warnings.contains(.ambiguous) { warnings.append(.invalidDate) }
            }
        }
        if times.isEmpty, !matches(#"\d+:"#, phrase).isEmpty { warnings.append(.invalidDate) }
        if times.isEmpty, relatives.isEmpty, dateCount == 1 {
            var base = calendar.startOfDay(for: context.now)
            if let match = days.first {
                let name = capture(match, 1, phrase)?.lowercased()
                base = calendar.date(byAdding: .day, value: name == "послезавтра" ? 2 : name == "завтра" ? 1 : 0, to: base) ?? base
            } else if let match = weekdaysFound.first, let name = capture(match, 1, phrase)?.lowercased(), let i = weekdays.firstIndex(of: name) {
                base = calendar.date(byAdding: .day, value: (i + 1 - calendar.component(.weekday, from: base) + 7) % 7, to: base) ?? base
            } else if let match = absolutes.first {
                let d = Int(capture(match, 1, phrase) ?? "") ?? 0
                let m = months.firstIndex(of: capture(match, 2, phrase)?.lowercased() ?? "").map { $0 + 1 } ?? 0
                let y = Int(capture(match, 3, phrase) ?? "") ?? calendar.component(.year, from: base)
                if let proposed = calendar.date(from: DateComponents(year: y, month: m, day: d)), calendar.component(.day, from: proposed) == d, calendar.component(.month, from: proposed) == m { base = proposed }
                else { warnings.append(.invalidDate) }
            }
            if !warnings.contains(.invalidDate) { date = base; precision = .day; warnings.removeAll { $0 == .missingTime } }
        } else if date != nil { precision = .time }
        var title = phrase
        for pattern in [relativePattern, absolutePattern, weekdayPattern, dayPattern, timePattern] {
            title = replace(pattern, in: title, with: " ")
        }
        // Unsupported leftover temporal clauses must not silently become a different schedule.
        if !matches(#"\b(?:через|или)\b|\b\d+\s+(?:минут|час|дней|недель)"#, title).isEmpty {
            date = nil; warnings.append(.ambiguous)
        }
        title = cleanTitle(title, locale: context.locale)
        if title.isEmpty { title = source; warnings.append(.missingTitle) }
        if date == nil { precision = .none }
        if let date, precision == .day ? date < calendar.startOfDay(for: context.now) : date <= context.now { warnings.append(.pastDate) }
        let alarmOverride: Bool? = matches(#"без\s+(?:будильника|сигнала)|не\s+(?:ставь|включай)\s+будильник"#, phrase).isEmpty ? nil : false
        let calendarOverride: Bool? = matches(#"без\s+календаря|не\s+добавляй\s+в\s+календарь"#, phrase).isEmpty ? nil : false
        let preferences = TaskDateRules.defaults(date: date, precision: precision, alarm: alarmOverride, calendar: calendarOverride, calendarAvailable: context.calendarEnabled && context.calendarID != nil)
        return ReminderDraft(sourceText: source, title: title, date: date, warnings: Array(Set(warnings)).sorted { $0.rawValue < $1.rawValue }, alarmEnabled: preferences.alarm, datePrecision: precision, calendarEnabled: preferences.calendar, dateTimeZoneID: context.timeZone.identifier, alarmPreference: alarmOverride, calendarPreference: calendarOverride)
    }

    func containsNamedCalendarDate(_ text: String) -> Bool {
        let names = months.joined(separator: "|")
        return text.range(of: #"\b[0-9]{1,2}\s+(?:"# + names + #")\b"#, options: [.regularExpression, .caseInsensitive]) != nil
    }

    /// Conservative exclusion guard, not a second schedule parser. Unknown/mixed language stays unconstrained.
    func containsTemporalCue(_ text: String) -> Bool {
        let known = (Array(numbers.keys) + months + weekdays).map(NSRegularExpression.escapedPattern(for:)).joined(separator: "|")
        let modifiers = #"сегодня|завтра|послезавтра|сейчас|потом|позже|попозже|скоро|когда|если|или|пока|к|до|после|перед|на|через|утр\p{L}*|вечер\p{L}*|ноч\p{L}*|полноч\p{L}*|полден\p{L}*|полдень|минут\p{L}*|час\p{L}*|недел\p{L}*|месяц\p{L}*|год\p{L}*|день|дня|дней|днём|днем|будущ\p{L}*|кажд\p{L}*|еж\p{L}*|срок\p{L}*|дата|время|таймер|раз|дважды|трижды|зим\p{L}*|летом|осен\p{L}*|весной|рождеств\p{L}*|пасх\p{L}*"#
        return !matches(#"[\dA-Za-z]|\b(?:"# + known + "|" + modifiers + #")\b"#, text).isEmpty
    }

    private func number(_ text: String) -> Int? {
        let text = text.lowercased().replacingOccurrences(of: "ё", with: "е")
        if let n = Int(text) { return n }
        let parts = text.split(separator: " ").map(String.init)
        guard !parts.isEmpty, parts.allSatisfy({ numbers[$0] != nil }) else { return nil }
        return parts.reduce(0) { $0 + (numbers[$1] ?? 0) }
    }
    func cleanTitle(_ text: String, locale: Locale) -> String {
        var value = replace(#"\s+"#, in: text, with: " ").trimmingCharacters(in: .whitespacesAndNewlines.union(.punctuationCharacters))
        let intro = #"^(?:слушай|пожалуйста|напомни(?:\s+мне)?|поставь\s+напоминание(?:\s+на)?|нужно|надо|не\s+забудь)\b[,\s:]*"#
        while true {
            let updated = replace(intro, in: value, with: "").trimmingCharacters(in: .whitespacesAndNewlines.union(.punctuationCharacters))
            if updated == value { break }; value = updated
        }
        guard let first = value.first else { return "" }
        return String(first).uppercased(with: locale) + value.dropFirst()
    }
    private func matches(_ pattern: String, _ text: String) -> [NSTextCheckingResult] {
        guard let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive) else { return [] }
        return regex.matches(in: text, range: NSRange(text.startIndex..., in: text))
    }
    private func capture(_ match: NSTextCheckingResult, _ group: Int, _ text: String) -> String? {
        guard let range = Range(match.range(at: group), in: text) else { return nil }
        return String(text[range])
    }
    private func replace(_ pattern: String, in text: String, with replacement: String) -> String {
        guard let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive) else { return text }
        return regex.stringByReplacingMatches(in: text, range: NSRange(text.startIndex..., in: text), withTemplate: replacement)
    }
}
