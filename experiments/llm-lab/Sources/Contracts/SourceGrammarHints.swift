import Foundation

/// Structural hints, not a calendar resolver. No oracle, now, date arithmetic,
/// weekday conversion or action extraction participates in generation constraints.
struct SourceGrammarHints: Sendable {
    let source: String
    let cues: TemporalCueInventory
    let dateCandidates: [String]
    let timeCandidates: [String]
    let repeatCandidates: [String]
    let preferenceCandidates: [String]
    let dateClauseCount: Int
    let timeClauseCount: Int
    let uncertainTemporal: Bool
    let preferences: ContractPreferences?
    let unnamedAlarm: Bool

    init(_ input: String) {
        source = RuleBasedInterpreter.normalizedTranscript(input)
        cues = TemporalCueInventory(source)
        preferences = try? ContractPreferences.spoken(folded(source))
        unnamedAlarm = hasPattern(#"^\s*поставь\s+будильник\b"#, source)
        let months = #"января|февраля|марта|апреля|мая|июня|июля|августа|сентября|октября|ноября|декабря"#
        let weekdays = #"воскресенье|понедельник|вторник|среду|четверг|пятницу|субботу"#
        let number = #"(?:[0-9]{1,6}|(?:двадцать|тридцать|сорок|пятьдесят)(?:\s+(?:один|одну|два|две|три|четыре|пять|шесть|семь|восемь|девять))?|ноль|один|одну|два|две|три|четыре|пять|шесть|семь|восемь|девять|десять|одиннадцать|двенадцать|тринадцать|четырнадцать|пятнадцать|шестнадцать|семнадцать|восемнадцать|девятнадцать)"#
        let relative = #"\bчерез\s+(?:"# + number + #"\s+(?:минуту|минуты|минут|час|часа|часов)|час)\b"#
        let dates = #"\b(?:послезавтра|завтра|сегодня)\b|\b[0-9]{1,2}\s+(?:"# + months + #")(?:\s+[0-9]{4}(?:\s+года)?)?\b|\b(?:в|на)\s+(?:"# + weekdays + #")\b|"# + relative
        let qualifier = #"(?:\s+(?:утра|утром|вечера|вечером|дня|днем|днём|ночи|ночью))?"#
        let clockNumber = number.replacingOccurrences(of: "[0-9]{1,6}", with: "[0-9]{1,2}")
        let clocks = #"\b(?:в|на)\s+(?:полночь|полдень|"# + clockNumber + #"(?::[0-9]{2})?"# + qualifier + #")(?![\p{L}\p{N}:]|\s+(?:раз|раза|разы)\b)|(?<![\p{L}\p{N}:])[0-9]{1,2}:[0-9]{2}(?![\p{L}\p{N}:])"#
        let selected = #"\bкажд(?:ый|ую|ое)\s+(?:"# + weekdays + #")(?:\s*(?:,|и)\s*(?:"# + weekdays + #"))*\b"#
        let repeats = selected + #"|\bкаждые\s+"# + number + #"\s+(?:минуты|минут|часа|часов|дня|дней|недели|недель|месяца|месяцев)\b|\b(?:каждый\s+(?:день|месяц)|каждую\s+неделю|ежедневно|еженедельно|ежемесячно)\b|\b(?:[0-9]{1,2}|\p{L}+)\s+числа\s+каждого\s+месяца\b"#
        let controls = #"\b(?:без\s+(?:будильника|сигнала|календаря)|не\s+(?:ставь|включай)\s+будильник|не\s+добавляй\s+в\s+календарь|(?:включи|поставь)\s+будильник|с\s+будильником|(?:добавь|запиши)\s+(?:это\s+|задачу\s+|напоминание\s+|событие\s+)?в\s+календарь)\b"#
        let dateRanges = Self.ranges(dates, in: source)
        let timeRanges = Self.ranges(clocks, in: source)
        let repeatRanges = Self.ranges(repeats, in: source)
        let preferenceRanges = Self.ranges(controls, in: source)
        dateClauseCount = dateRanges.count; timeClauseCount = timeRanges.count
        dateCandidates = Self.cover(dateRanges, in: source)
        timeCandidates = Self.cover(timeRanges, in: source)
        repeatCandidates = Self.cover(repeatRanges, in: source)
        preferenceCandidates = unnamedAlarm ? [] : Self.cover(preferenceRanges, in: source)
        uncertainTemporal = hasPattern(#"\b(?:вчера|позавчера|после\s+(?:обеда|ужина|работы)|до\s+конца\s+недели|на\s+следующей\s+неделе)\b"#, source) || (cues.vague && timeRanges.isEmpty)
    }
    private static func ranges(_ pattern: String, in source: String) -> [NSRange] {
        guard let regex = try? NSRegularExpression(pattern: pattern, options: .caseInsensitive) else { return [] }
        // Alternatives can match a bare clock inside the preposition clock. The regex
        // returns non-overlapping maximal matches, preserving original UTF16 offsets.
        return regex.matches(in: source, range: NSRange(source.startIndex..., in: source)).map(\.range)
    }
    private static func cover(_ ranges: [NSRange], in source: String) -> [String] {
        guard let first = ranges.first, let last = ranges.last,
              let range = Range(NSRange(location: first.location, length: NSMaxRange(last)-first.location), in: source) else { return [] }
        // Multiple conditions stay together (including conjunctions). They are not
        // silently reduced to one alternative; the semantic parser can reject them.
        return [String(source[range])]
    }
    var typedAlternatives: [String] {
        var values: [String] = []
        if cues.repetition {
            if hasPattern(#"\bкажд(?:ый|ую|ое)\s+(?:воскресенье|понедельник|вторник|среду|четверг|пятницу|субботу)\b"#, source) { values = ["weekly"] }
            else if hasPattern(#"\bчисла\s+каждого\s+месяца\b"#, source) { values = ["monthly"] }
            else if !repeatCandidates.isEmpty { values = ["elapsed", "interval"] }
            else { values = ["weekly", "elapsed", "interval", "monthly"] }
        } else {
            if cues.elapsed { values.append("after") }
            if cues.day || cues.clock { values.append("once") }
        }
        if values.isEmpty, !cues.any, !uncertainTemporal { values = ["none"] }
        if values.isEmpty { values = ["once", "after", "weekly", "elapsed", "interval", "monthly"] }
        return values + ["reject"]
    }
}

/// Quoting a terminal twice lets GBNF emit a JSON-encoded source string exactly.
func grammarLiteral(_ text: String) -> String {
    let encoder = JSONEncoder(); encoder.outputFormatting = [.withoutEscapingSlashes]
    return String(decoding: try! encoder.encode(text), as: UTF8.self)
}
func sourceStringRule(_ candidates: [String]) -> String {
    candidates.isEmpty ? "nonempty" : candidates.map { grammarLiteral(grammarLiteral($0)) }.joined(separator: " | ")
}
let nonemptyGrammar = #"""
nonempty ::= "\"" ([^"\\\x00-\x1F] | "\\" (["\\/bfnrt] | "u" [0-9a-fA-F]{4}))+ "\""
"""#
