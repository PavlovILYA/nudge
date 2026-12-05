import Foundation

/// Portable interpretation boundary. No persistence or platform service dependencies.
protocol LLMContract: Sendable {
    var id: String { get }
    var promptVersion: String { get }
    var system: String { get }
    func grammar(source: String, context: InterpretationContext) async throws -> String
    func interpret(json: String, source: String, context: InterpretationContext, trace: inout ContractTrace) async throws -> ReminderDraft
}
struct ContractTrace: Codable, Sendable {
    var decodeMS: Double?
    var resolveMS: Double?
    var validationMS: Double?
    var jsonValid = false
    var schemaValid = false
    var spansGrounded: Bool?
    var parserUnsupported = false
    var stage = "decode"
    var normalizations: [String] = []
    // Causal correction/harm cannot be inferred merely from final oracle agreement.
    var modelErrorsCorrected: Int? = nil
    var swiftErrorsIntroduced: Int? = nil
}
struct ContractError: LocalizedError, Sendable {
    let code: String
    let detail: String
    init(_ code: String, _ detail: String) { self.code = code; self.detail = detail }
    var errorDescription: String? { code + ": " + detail }
}
struct ContractKey: CodingKey {
    let stringValue: String
    var intValue: Int? { nil }
    init(stringValue: String) { self.stringValue = stringValue }
    init?(intValue: Int) { return nil }
    init(_ value: String) { stringValue = value }
}
extension KeyedDecodingContainer where Key == ContractKey {
    func strict(_ allowed: [String], required: [String] = []) throws {
        let keys = Set(allKeys.map(\.stringValue))
        guard keys.isSubset(of: Set(allowed)), Set(required).isSubset(of: keys) else {
            throw ContractError("json_schema_field", "Unknown or missing fields: " + keys.sorted().joined(separator: ","))
        }
        for key in allKeys where try decodeNil(forKey: key) { throw ContractError("json_schema_field", "Explicit null: " + key.stringValue) }
    }
    func get<T: Decodable>(_ name: String) throws -> T { try decode(T.self, forKey: ContractKey(name)) }
    func optional<T: Decodable>(_ name: String) throws -> T? { try decodeIfPresent(T.self, forKey: ContractKey(name)) }
}
func contractDecode<T: Decodable>(_ type: T.Type, json: String) throws -> T {
    guard json.utf8.count <= 16384 else { throw ContractError("json_schema", "Output exceeds 16 KiB") }
    // Foundation collapses duplicate object keys before Decodable sees them.
    // Validate syntax first, then inspect raw JSON string tokens to reject ambiguity.
    _ = try JSONSerialization.jsonObject(with: Data(json.utf8))
    let regex = try NSRegularExpression(pattern: #""(?:[^"\\]|\\.)*"|[{}\[\]:]"#)
    let tokens = regex.matches(in: json, range: NSRange(json.startIndex..., in: json)).compactMap { Range($0.range, in: json).map { String(json[$0]) } }
    var objects: [Set<String>?] = []
    for (index, token) in tokens.enumerated() {
        if token == "{" { objects.append([]) }
        else if token == "[" { objects.append(nil) }
        else if token == "}" || token == "]" { if !objects.isEmpty { objects.removeLast() } }
        else if token.hasPrefix("\""), index+1 < tokens.count, tokens[index+1] == ":", !objects.isEmpty, objects[objects.count-1] != nil {
            let key = try JSONDecoder().decode(String.self, from: Data(token.utf8))
            guard objects[objects.count-1]!.insert(key).inserted else { throw ContractError("json_schema_field", "Duplicate key: " + key) }
        }
    }
    return try JSONDecoder().decode(type, from: Data(json.utf8))
}
func contractMS(_ start: ContinuousClock.Instant) -> Double {
    let elapsed = start.duration(to: .now).components
    return Double(elapsed.seconds) * 1000 + Double(elapsed.attoseconds) / 1e15
}
func hasPattern(_ pattern: String, _ text: String) -> Bool {
    text.range(of: pattern, options: [.regularExpression, .caseInsensitive]) != nil
}
func folded(_ text: String) -> String {
    text.lowercased().replacingOccurrences(of: "ё", with: "е").replacingOccurrences(of: #"\s+"#, with: " ", options: .regularExpression).trimmingCharacters(in: .whitespacesAndNewlines)
}
struct ContractPreferences: Sendable {
    var alarm: Bool?
    var calendar: Bool?
    static func spoken(_ source: String) throws -> Self {
        // Quoted controls belong to the action. Refuse ambiguous quoting rather than stripping it.
        let offA = hasPattern(#"\b(?:без (?:будильника|сигнала)|не (?:ставь|включай) будильник)\b"#, source)
        let onA = hasPattern(#"\b(?:поставь будильник|включи будильник|с будильником|разбуди)\b"#, source)
        let offC = hasPattern(#"\b(?:без календаря|не добавляй в календарь)\b"#, source)
        let onC = hasPattern(#"\b(?:добавь|запиши) (?:это |задачу |напоминание |событие )?в календарь\b"#, source)
        guard !(offA && onA), !(offC && onC) else { throw ContractError("parameters_conflict", "Conflicting preferences") }
        return Self(alarm: offA ? false : onA ? true : nil, calendar: offC ? false : onC ? true : nil)
    }
    func requireMatch(source: String) throws {
        let spoken = try Self.spoken(source)
        guard alarm == spoken.alarm, calendar == spoken.calendar else {
            throw ContractError("parameters_conflict", "Preferences omitted, invented or inconsistent with source")
        }
    }
}
struct ContractClock: Sendable {
    let hour: Int
    let minute: Int
    init(_ value: String) throws {
        guard hasPattern(#"^([01][0-9]|2[0-3]):[0-5][0-9]$"#, value) else { throw ContractError("date_invalid", "Invalid HH:mm") }
        let parts = value.split(separator: ":")
        hour = Int(parts[0])!; minute = Int(parts[1])!
    }
}
/// Calendar primitives shared by the independent resolvers, never Flat normalization.
struct ContractCalendar {
    let context: InterpretationContext
    var calendar: Calendar { var cal = context.calendar; cal.timeZone = context.timeZone; return cal }
    var today: Date { calendar.startOfDay(for: context.now) }
    func addingDays(_ n: Int, to day: Date) throws -> Date {
        guard let date = calendar.date(byAdding: .day, value: n, to: day) else { throw ContractError("date_invalid", "Calendar addition") }
        return date
    }
    func date(year: Int?, month: Int, day: Int) throws -> Date {
        let y = year ?? calendar.component(.year, from: today)
        guard (1970...9999).contains(y), (1...12).contains(month), (1...31).contains(day),
              let value = calendar.date(from: DateComponents(year: y, month: month, day: day)),
              calendar.component(.year, from: value) == y, calendar.component(.month, from: value) == month,
              calendar.component(.day, from: value) == day else { throw ContractError("date_invalid", "Impossible calendar date") }
        return value
    }
    func at(_ clock: ContractClock, on day: Date) throws -> Date {
        guard let date = TaskDateRules.wallTime(on: day, hour: clock.hour, minute: clock.minute, calendar: calendar) else {
            throw ContractError("date_invalid", "Missing or ambiguous wall clock")
        }
        return date
    }
    func nextWeekday(_ weekday: Int) throws -> Date {
        try addingDays((weekday - calendar.component(.weekday, from: today) + 7) % 7, to: today)
    }
    func recurring(_ rule: RecurrenceRule, clock: ContractClock?, start: Date? = nil) throws -> (Date, TaskDatePrecision) {
        do { try rule.validate() } catch { throw ContractError("date_invalid", "Invalid recurrence") }
        if rule.isElapsedInterval {
            guard clock == nil, start == nil else { throw ContractError("parameters_conflict", "Elapsed repeat with calendar anchor") }
            return (context.now.addingTimeInterval(Double(rule.interval) * (rule.unit == .minutes ? 60 : 3600)), .time)
        }
        var anchor = start ?? today
        if let day = rule.monthDay, start == nil {
            guard let next = calendar.nextDate(after: today.addingTimeInterval(-1), matching: DateComponents(day: day, hour: 0, minute: 0), matchingPolicy: .strict) else { throw ContractError("date_invalid", "Monthly anchor") }
            anchor = next
        }
        if let clock {
            anchor = try at(clock, on: anchor)
            if anchor <= context.now, start == nil { anchor = try at(clock, on: addingDays(1, to: today)) }
        }
        return (try rule.first(anchor: anchor), clock == nil ? .day : .time)
    }
    func draft(source: String, title: String, date: Date?, precision: TaskDatePrecision, rule: RecurrenceRule?, preferences: ContractPreferences) throws -> ReminderDraft {
        guard !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty, title.count <= 512 else { throw ContractError("title_missing", "Missing action") }
        if let date, precision == .day ? date < today : date <= context.now { throw ContractError("date_past", "Past requested date") }
        if preferences.calendar == true && date == nil { throw ContractError("parameters_conflict", "Calendar needs a date") }
        let defaults = TaskDateRules.defaults(date: date, precision: precision, alarm: preferences.alarm, calendar: preferences.calendar, calendarAvailable: context.calendarEnabled && context.calendarID != nil)
        return ReminderDraft(sourceText: source, title: title, date: date, warnings: [], alarmEnabled: defaults.alarm, recurrence: rule, datePrecision: precision, calendarEnabled: defaults.calendar, dateTimeZoneID: context.timeZone.identifier, alarmPreference: preferences.alarm, calendarPreference: preferences.calendar)
    }
}
let contractGrammarPrimitives = #"""
string ::= "\"" ([^"\\\x00-\x1F] | "\\" (["\\/bfnrt] | "u" [0-9a-fA-F]{4}))* "\""
boolean ::= "true" | "false"
positive ::= [1-9] [0-9]{0,5}
ws ::= [ \t\n\r]{0,2}
"""#

/// Conservative lexical inventory only: no calendar values, no Flat normalization.
/// Both independent resolvers must refuse to lose a clearly temporal condition.
struct TemporalCueInventory {
    static let weekdayPattern = #"\b(?:в|на) (?:понедельник|вторник|среду|четверг|пятницу|субботу|воскресенье)\b"#
    static let clockPattern = #"\b(?:в|на) (?:[0-9]{1,2}(?::[0-9]{2})?(?![0-9:]|\s+(?:раз|раза|разы)\b)|полночь|полдень|(?:ноль|один|два|две|три|четыре|пять|шесть|семь|восемь|девять|десять|одиннадцать|двенадцать|тринадцать|четырнадцать|пятнадцать|шестнадцать|семнадцать|восемнадцать|девятнадцать|двадцать|тридцать)\b)|\b[0-9]{1,2}:[0-9]{2}\b"#
    static let dayPattern = #"\b(?:сегодня|завтра|послезавтра)\b|\b[0-9]{1,2} (?:января|февраля|марта|апреля|мая|июня|июля|августа|сентября|октября|ноября|декабря)\b"#
    static let repeatPattern = #"\b(?:кажд\p{L}*|ежедневно|еженедельно|ежемесячно|по \p{L}+(?:ам|ям))\b"#
    static let vaguePattern = #"\b(?:позже|попозже|потом|скоро|вечером|утром|ночью)\b|\b(?:на|в) (?:следующ\p{L}*|будущ\p{L}*) (?:недел\p{L}*|месяц\p{L}*|год\p{L}*)\b"#
    let clock: Bool
    let day: Bool
    let elapsed: Bool
    let repetition: Bool
    let vague: Bool
    init(_ text: String) {
        let source = folded(RuleBasedInterpreter.normalizedTranscript(text))
        clock = hasPattern(Self.clockPattern, source)
        day = hasPattern(Self.dayPattern, source) || hasPattern(Self.weekdayPattern, source)
        elapsed = hasPattern(#"\bчерез\b"#, source)
        repetition = hasPattern(Self.repeatPattern, source)
        vague = hasPattern(Self.vaguePattern, source)
    }
    var any: Bool { clock || day || elapsed || repetition || vague }
}
