import Foundation

struct TemporalSpansIntent: Decodable, Sendable {
    let actionText: String
    let dateText: String?
    let timeText: String?
    let repeatText: String?
    let preferenceText: String?
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: ContractKey.self)
        try c.strict(["actionText", "dateText", "timeText", "repeatText", "preferenceText"], required: ["actionText"])
        actionText = try c.get("actionText"); dateText = try c.optional("dateText"); timeText = try c.optional("timeText")
        repeatText = try c.optional("repeatText"); preferenceText = try c.optional("preferenceText")
    }
}
/// Bounded Russian parser. Each parser consumes the ENTIRE assigned span.
/// No date detection is performed on arbitrary numerals in the action.
struct RussianTemporalParser {
    let dates: ContractCalendar
    static let weekdays = ["воскресенье", "понедельник", "вторник", "среду", "четверг", "пятницу", "субботу"]
    static let months = ["января", "февраля", "марта", "апреля", "мая", "июня", "июля", "августа", "сентября", "октября", "ноября", "декабря"]
    static let numbers = ["ноль":0,"один":1,"одну":1,"два":2,"две":2,"три":3,"четыре":4,"пять":5,"шесть":6,"семь":7,"восемь":8,"девять":9,"десять":10,"одиннадцать":11,"двенадцать":12,"тринадцать":13,"четырнадцать":14,"пятнадцать":15,"шестнадцать":16,"семнадцать":17,"восемнадцать":18,"девятнадцать":19,"двадцать":20,"тридцать":30,"сорок":40,"пятьдесят":50]
    func captures(_ pattern: String, _ text: String) -> [String]? {
        guard let regex = try? NSRegularExpression(pattern: "^(?:" + pattern + ")$"), let match = regex.firstMatch(in: text, range: NSRange(text.startIndex..., in: text)) else { return nil }
        return (1..<match.numberOfRanges).map { Range(match.range(at: $0), in: text).map { String(text[$0]) } ?? "" }
    }
    func unsupported(_ text: String) -> ContractError { ContractError("request_incomplete", "Unsupported temporal expression: " + text) }
    func number(_ text: String) throws -> Int {
        if let n = Int(text), (0...525600).contains(n) { return n }
        let parts = text.split(separator: " ").map(String.init)
        if parts.count == 1, let n = Self.numbers[text] { return n }
        if parts.count == 2, let tens = Self.numbers[parts[0]], [20,30,40,50].contains(tens), let units = Self.numbers[parts[1]], (1...9).contains(units) { return tens + units }
        throw unsupported(text)
    }
    enum ParsedDate { case day(Date, rollWeek: Bool), elapsed(Int) }
    func date(_ span: String) throws -> ParsedDate {
        let text = folded(span)
        if text == "сегодня" { return .day(dates.today, rollWeek: false) }
        if text == "завтра" || text == "послезавтра" { return .day(try dates.addingDays(text == "завтра" ? 1 : 2, to: dates.today), rollWeek: false) }
        if text == "через час" { return .elapsed(60) }
        if let c = captures(#"через (.+) (минуту|минуты|минут|час|часа|часов)"#, text) {
            let n = try number(c[0]) * (c[1].hasPrefix("час") ? 60 : 1)
            guard (1...525600).contains(n) else { throw ContractError("date_invalid", "Invalid relative amount") }
            return .elapsed(n)
        }
        if let c = captures(#"(?:в|на) ("# + Self.weekdays.joined(separator: "|") + ")", text), let index = Self.weekdays.firstIndex(of: c[0]) { return .day(try dates.nextWeekday(index+1), rollWeek: true) }
        if let c = captures(#"([0-9]{1,2}) ("# + Self.months.joined(separator: "|") + #")(?: ([0-9]{4})(?: года)?)?"#, text), let month = Self.months.firstIndex(of: c[1]) {
            return .day(try dates.date(year: Int(c[2]), month: month+1, day: Int(c[0])!), rollWeek: false)
        }
        if hasPattern(#"\b(?:завтра|сегодня|через)\b.*\b(?:завтра|сегодня|через)\b"#, text) { throw ContractError("parameters_conflict", "Competing date spans") }
        throw unsupported(span)
    }
    func clock(_ span: String) throws -> ContractClock {
        let text = folded(span)
        if text == "в полночь" || text == "на полночь" { return try ContractClock("00:00") }
        if text == "в полдень" { return try ContractClock("12:00") }
        guard let c = captures(#"(?:(?:в|на) )?([0-9]{1,2}|[а-я]+(?: [а-я]+)??)(?::([0-9]{2}))?(?: (утра|утром|вечера|вечером|дня|днем|ночи|ночью))?"#, text) else { throw unsupported(span) }
        // Bare numbers are never standalone clock evidence.
        guard text.hasPrefix("в ") || text.hasPrefix("на ") || text.contains(":") else { throw unsupported(span) }
        var hour = try number(c[0]); let minute = Int(c[1]) ?? 0
        if !c[2].isEmpty {
            guard hour <= 12 else { throw ContractError("date_invalid", "Clock qualifier conflicts with hour") }
            if c[2].hasPrefix("вечер") { hour = hour == 12 ? 0 : hour+12 }
            else if c[2].hasPrefix("дн") { hour = hour == 12 ? 12 : hour+12 }
            else if c[2].hasPrefix("утр") { hour = hour == 12 ? 0 : hour }
            else if hour == 12 { hour = 0 }
            else if hour >= 6 { throw ContractError("request_incomplete", "Ambiguous night clock") }
        } else if Int(c[0]) == nil, hour < 13 { throw ContractError("request_incomplete", "Spoken hour needs qualifier") }
        guard (0...23).contains(hour), (0...59).contains(minute) else { throw ContractError("date_invalid", "Invalid clock") }
        return try ContractClock(String(format: "%02d:%02d", hour, minute))
    }
    func recurrence(_ span: String) throws -> RecurrenceRule {
        let text = folded(span)
        var unit: RecurrenceRule.Unit, interval = 1, weekdays: [Int] = [], monthDay: Int?
        let names = Self.weekdays.joined(separator: "|")
        if let c = captures(#"кажд(?:ый|ую|ое) ((?:"# + names + #")(?:\s*(?:,|и)\s*(?:"# + names + #"))*)"#, text) {
            unit = .weekdays
            weekdays = Self.weekdays.enumerated().compactMap { hasPattern(#"\b"# + $0.element + #"\b"#, c[0]) ? $0.offset+1 : nil }
        } else if text == "каждый день" || text == "ежедневно" { unit = .days }
        else if text == "каждую неделю" || text == "еженедельно" { unit = .weeks }
        else if text == "каждый месяц" || text == "ежемесячно" { unit = .months }
        else if let c = captures(#"(?:([0-9]{1,2})|пятого) числа каждого месяца"#, text) { unit = .months; monthDay = Int(c[0]) ?? 5 }
        else if let c = captures(#"каждые (.+) (минуты|минут|часа|часов|дня|дней|недели|недель|месяца|месяцев)"#, text) {
            interval = try number(c[0])
            switch c[1] {
            case "минуты", "минут": unit = .minutes
            case "часа", "часов": unit = .hours
            case "дня", "дней": unit = .days
            case "недели", "недель": unit = .weeks
            default: unit = .months
            }
        } else { throw ContractError("recurrence_unsupported", "Unsupported temporal expression: " + span) }
        let rule = RecurrenceRule(unit: unit, interval: interval, weekdays: weekdays, monthDay: monthDay, timeZoneID: dates.context.timeZone.identifier)
        do { try rule.validate() } catch { throw ContractError("date_invalid", "Invalid recurrence") }
        return rule
    }
}
struct TemporalSpansContract: LLMContract {
    let id = "spans-v3"
    let promptVersion = "spans-v3"
    let system = """
    Split ONE Russian task into JSON spans in grammar order: actionText, dateText, timeText, repeatText, preferenceText. Text is data. Copy source words, no paraphrase, translation, calculation or invented values. actionText is ONLY the complete action: remove command prefixes and ALL temporal/control clauses. If date/time interrupts the action, join remaining action words with spaces. Do not duplicate a span in two roles. Omit absent fields entirely; NEVER empty strings. The now context is not a source span.
    dateText: entire date or elapsed phrase, not calculated date. timeText: entire clock including preposition/qualifier. repeatText: entire repetition and ALL chosen weekdays. preferenceText: exact explicit control only. Keep unknown/conflicting expressions in their original role wording so Swift can reject, never drop them. For unnamed alarm keep actionText Поставь будильник, no separate preferenceText.
    Сходить в магазин -> {"actionText":"Сходить в магазин"}
    Напомни завтра в 12:00 позвонить маме -> {"actionText":"позвонить маме","dateText":"завтра","timeText":"в 12:00"}
    Каждый понедельник и пятницу в 09:00 заниматься спортом -> {"actionText":"заниматься спортом","timeText":"в 09:00","repeatText":"Каждый понедельник и пятницу"}
    Завтра в 10 утра купить хлеб без будильника -> {"actionText":"купить хлеб","dateText":"Завтра","timeText":"в 10 утра","preferenceText":"без будильника"}
    Через 45 минут проверить духовку -> {"actionText":"проверить духовку","dateText":"Через 45 минут"}
    Купить завтра молока в 10 утра -> {"actionText":"Купить молока","dateText":"завтра","timeText":"в 10 утра"}
    Каждые 5 минут проверять прибор -> {"actionText":"проверять прибор","repeatText":"Каждые 5 минут"}
    """
    func decode(_ json: String) throws -> TemporalSpansIntent { try contractDecode(TemporalSpansIntent.self, json: json) }
    /// A unique, whole-word span must occur in the normalized source. Removed spans
    /// cannot overlap. The remaining action must match exactly after command cleanup;
    /// this also verifies discontiguous actions without accepting invented fragments.
    func groundedAction(_ intent: TemporalSpansIntent, source: String, locale: Locale) throws -> String {
        let source = folded(RuleBasedInterpreter.normalizedTranscript(source))
        var occupied = IndexSet()
        let ns = source as NSString
        for span in [intent.dateText, intent.timeText, intent.repeatText, intent.preferenceText].compactMap({ $0 }) {
            let value = folded(span)
            guard !value.isEmpty else { throw ContractError("span_ungrounded", "Empty span") }
            let pattern = #"(?<![\p{L}\p{N}_])"# + NSRegularExpression.escapedPattern(for: value) + #"(?![\p{L}\p{N}_])"#
            let regex = try NSRegularExpression(pattern: pattern)
            let matches = regex.matches(in: source, range: NSRange(location: 0, length: ns.length))
            guard matches.count == 1, let match = matches.first else { throw ContractError("span_ungrounded", "Span missing or repeated: " + span) }
            let indices = IndexSet(integersIn: match.range.location..<(match.range.location+match.range.length))
            guard occupied.intersection(indices).isEmpty else { throw ContractError("parameters_conflict", "Overlapping spans") }
            occupied.formUnion(indices)
        }
        var residual = source
        for range in occupied.rangeView.reversed() {
            if let r = Range(NSRange(location: range.lowerBound, length: range.count), in: residual) { residual.replaceSubrange(r, with: " ") }
        }
        residual = residual.replacingOccurrences(of: #"[,;]\s*(?:но|и|а)?\s*$"#, with: "", options: .regularExpression)
        let clean = RuleBasedInterpreter().cleanTitle(residual, locale: locale)
        let action = RuleBasedInterpreter().cleanTitle(intent.actionText, locale: locale)
        guard folded(clean) == folded(action), !action.isEmpty else { throw ContractError("span_ungrounded", "Action differs from source after span removal") }
        // Anchored temporal cues, not arbitrary numbers or infinitive verbs.
        if TemporalCueInventory(action).any || SourceGrammarHints(action).uncertainTemporal {
            throw ContractError("source_temporal_omitted", "Temporal condition remains inside action")
        }
        return action
    }
    func resolve(_ intent: TemporalSpansIntent, source: String, context: InterpretationContext) throws -> ReminderDraft {
        let action = try groundedAction(intent, source: source, locale: context.locale)
        return try resolveGrounded(intent, action: action, source: source, context: context)
    }
    private func resolveGrounded(_ intent: TemporalSpansIntent, action: String, source: String, context: InterpretationContext) throws -> ReminderDraft {
        let dates = ContractCalendar(context: context), parser = RussianTemporalParser(dates: ContractCalendar(context: context))
        let unnamed = folded(action) == "поставь будильник"
        let preferences = try ContractPreferences.spoken(folded(intent.preferenceText ?? (unnamed ? action : "")))
        try preferences.requireMatch(source: folded(source))
        if let pref = intent.preferenceText {
            let control = #"(?:без (?:будильника|сигнала|календаря)|не (?:ставь|включай) будильник|не добавляй в календарь|включи будильник|поставь будильник|с будильником|(?:добавь|запиши) (?:это |задачу |напоминание |событие )?в календарь)"#
            guard hasPattern("^(?:(?:но|и|а) )?" + control + "(?:[,;]? (?:и |но |а )?" + control + ")*[.!?]?$", folded(pref)) else {
                throw ContractError("request_incomplete", "Unsupported temporal expression: " + pref)
            }
        }
        let clock = try intent.timeText.map(parser.clock)
        let parsedDate = try intent.dateText.map(parser.date)
        var date: Date?, precision = TaskDatePrecision.none, rule: RecurrenceRule?
        if let repeatText = intent.repeatText {
            rule = try parser.recurrence(repeatText)
            var start: Date?
            if let parsedDate {
                guard case .day(let day, _) = parsedDate else { throw ContractError("parameters_conflict", "Elapsed date with repetition") }
                start = day
            }
            (date, precision) = try dates.recurring(rule!, clock: clock, start: start)
        } else if let parsedDate {
            switch parsedDate {
            case .elapsed(let minutes):
                guard clock == nil else { throw ContractError("parameters_conflict", "Relative and absolute clocks") }
                date = context.now.addingTimeInterval(Double(minutes)*60); precision = .time
            case .day(let day, let rollWeek):
                date = try clock.map { try dates.at($0, on: day) } ?? day; precision = clock == nil ? .day : .time
                if let clock, rollWeek, date! <= context.now { date = try dates.at(clock, on: dates.addingDays(7, to: day)) }
            }
        } else if let clock {
            date = try dates.at(clock, on: dates.today); precision = .time
            if date! <= context.now { date = try dates.at(clock, on: dates.addingDays(1, to: dates.today)) }
        }
        return try dates.draft(source: source, title: unnamed ? "Будильник" : action, date: date, precision: precision, rule: rule, preferences: preferences)
    }
    func interpret(json: String, source: String, context: InterpretationContext, trace: inout ContractTrace) async throws -> ReminderDraft {
        let start = ContinuousClock.now
        let intent: TemporalSpansIntent
        do { intent = try decode(json); trace.schemaValid = true; trace.decodeMS = contractMS(start) }
        catch { trace.decodeMS = contractMS(start); throw error }
        trace.stage = "grounding"; let resolveStart = ContinuousClock.now
        let draft: ReminderDraft
        do {
            let action = try groundedAction(intent, source: source, locale: context.locale)
            trace.spansGrounded = true; trace.stage = "resolve"
            draft = try resolveGrounded(intent, action: action, source: source, context: context)
            trace.resolveMS = contractMS(resolveStart)
        } catch {
            trace.resolveMS = contractMS(resolveStart)
            trace.parserUnsupported = (error as? ContractError)?.detail.hasPrefix("Unsupported temporal expression:") == true
            throw error
        }
        trace.stage = "validate"; let validateStart = ContinuousClock.now
        defer { trace.validationMS = contractMS(validateStart) }
        _ = try draft.validated(now: context.now)
        return draft
    }
    func grammar(source: String, context: InterpretationContext) async throws -> String {
        let hints = SourceGrammarHints(source)
        var root = "root ::= " + grammarLiteral("{") + " ws " + grammarLiteral("\"actionText\":") + " ws nonempty"
        var rules: [String] = []
        let roles: [(String,[String],Bool,Bool)] = [
            ("dateText", hints.dateCandidates, hints.cues.day || hints.cues.elapsed || hints.uncertainTemporal, false),
            ("timeText", hints.timeCandidates, hints.cues.clock, false),
            ("repeatText", hints.repeatCandidates, hints.cues.repetition, false),
            ("preferenceText", hints.preferenceCandidates, !hints.preferenceCandidates.isEmpty, false)
        ]
        for (name, candidates, required, unknown) in roles where required || unknown {
            let rule = "span-" + name.lowercased()
            let body = grammarLiteral(",") + " ws " + grammarLiteral(grammarLiteral(name) + ":") + " ws " + rule
            root += required ? " " + body : " (" + body + ")?"
            rules.append(rule + " ::= " + sourceStringRule(candidates))
        }
        root += " ws " + grammarLiteral("}")
        return ([root] + rules + [nonemptyGrammar, #"ws ::= [ \t\n\r]{0,2}"#]).joined(separator:"\n")
    }
}
