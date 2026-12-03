import Foundation

enum NamedWeekday: String, Decodable, CaseIterable, Sendable {
    case sunday, monday, tuesday, wednesday, thursday, friday, saturday
    var foundationValue: Int { Self.allCases.firstIndex(of: self)! + 1 }
}
enum ScheduleDay: Sendable {
    case offset(Int), weekday(NamedWeekday), date(year: Int?, month: Int, day: Int)
    init(_ text: String) throws {
        switch text {
        case "today": self = .offset(0)
        case "tomorrow": self = .offset(1)
        case "day_after_tomorrow": self = .offset(2)
        default:
            if let day = NamedWeekday(rawValue: text) { self = .weekday(day); return }
            if text.hasPrefix("offset:"), let n = Int(text.dropFirst(7)), (-3650...3650).contains(n) { self = .offset(n); return }
            guard hasPattern(#"^(?:[0-9]{4}-)?[0-9]{2}-[0-9]{2}$"#, text) else { throw ContractError("date_invalid", "Unsupported day") }
            let parts = text.split(separator: "-").map { Int($0)! }
            self = .date(year: parts.count == 3 ? parts[0] : nil, month: parts[parts.count-2], day: parts.last!)
        }
    }
    func resolve(_ dates: ContractCalendar) throws -> Date {
        switch self {
        case .offset(let n): try dates.addingDays(n, to: dates.today)
        case .weekday(let name): try dates.nextWeekday(name.foundationValue)
        case .date(let y, let m, let d): try dates.date(year: y, month: m, day: d)
        }
    }
}
enum ScheduleIntent: Decodable, Sendable {
    case none
    case once(day: ScheduleDay?, clock: ContractClock?)
    case after(minutes: Int)
    case weekly(days: [NamedWeekday], clock: ContractClock?, start: ScheduleDay?)
    case interval(unit: RecurrenceRule.Unit, every: Int, clock: ContractClock?, start: ScheduleDay?)
    case monthly(day: Int, every: Int, clock: ContractClock?, start: ScheduleDay?)
    case reject(String)
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: ContractKey.self)
        let type: String = try c.get("type")
        func clock() throws -> ContractClock? { try (c.optional("time") as String?).map(ContractClock.init) }
        func day(_ key: String) throws -> ScheduleDay? { try (c.optional(key) as String?).map(ScheduleDay.init) }
        switch type {
        case "none": try c.strict(["type"]); self = .none
        case "once":
            try c.strict(["type", "day", "time"])
            let d = try day("day"), t = try clock()
            guard d != nil || t != nil else { throw ContractError("json_schema_field", "once needs day or time") }
            self = .once(day: d, clock: t)
        case "after":
            try c.strict(["type", "minutes"], required: ["minutes"])
            let n: Int = try c.get("minutes")
            guard (1...525600).contains(n) else { throw ContractError("date_invalid", "Positive elapsed minutes required") }
            self = .after(minutes: n)
        case "weekly":
            try c.strict(["type", "days", "time", "start"], required: ["days"])
            let days: [NamedWeekday] = try c.get("days")
            guard !days.isEmpty, Set(days).count == days.count else { throw ContractError("json_schema_field", "Unique selected days required") }
            self = .weekly(days: days, clock: try clock(), start: try day("start"))
        case "interval":
            try c.strict(["type", "unit", "every", "time", "start"], required: ["unit", "every"])
            let unit: RecurrenceRule.Unit = try c.get("unit"), n: Int = try c.get("every")
            guard [.minutes,.hours,.days,.weeks,.months].contains(unit), (1...(unit == .minutes ? 1440 : 365)).contains(n) else { throw ContractError("date_invalid", "Invalid interval") }
            let t = try clock(), d = try day("start")
            guard ![.minutes,.hours].contains(unit) || (t == nil && d == nil) else { throw ContractError("json_schema_field", "Elapsed interval has no clock/start") }
            self = .interval(unit: unit, every: n, clock: t, start: d)
        case "monthly":
            try c.strict(["type", "day", "every", "time", "start"], required: ["day", "every"])
            let n: Int = try c.get("day"), every: Int = try c.get("every")
            guard (1...31).contains(n), (1...365).contains(every) else { throw ContractError("date_invalid", "Invalid monthly rule") }
            self = .monthly(day: n, every: every, clock: try clock(), start: try day("start"))
        case "reject":
            try c.strict(["type", "reason"], required: ["reason"])
            let reason: String = try c.get("reason")
            guard ["ambiguous", "unsupported", "conflict"].contains(reason) else { throw ContractError("json_schema_field", "Unknown rejection") }
            self = .reject(reason)
        default: throw ContractError("json_schema_field", "Unknown schedule type")
        }
    }
}
struct TypedScheduleIntent: Decodable, Sendable {
    let title: String?
    let schedule: ScheduleIntent
    let preferences: ContractPreferences
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: ContractKey.self)
        try c.strict(["title", "schedule", "alarm", "calendar"], required: ["schedule"])
        title = try c.optional("title"); schedule = try c.get("schedule")
        preferences = ContractPreferences(alarm: try c.optional("alarm"), calendar: try c.optional("calendar"))
    }
}
struct TypedScheduleContract: LLMContract {
    let id = "typed-v6"
    let promptVersion = "typed-v5"
    let system = """
    Parse ONE Russian task as JSON in grammar order: schedule, explicit alarm/calendar. Do NOT generate title: Swift preserves the source action. none ONLY without temporal conditions. once: day and/or time; day=today/tomorrow/day_after_tomorrow, English weekday or YYYY-MM-DD; time=24h HH:mm. after: positive minutes. weekly: ALL English days, optional time/start. interval: unit minutes/hours/days/weeks/months and every>0; minutes/hours cannot have time/start. monthly ONLY numbered monthly repetition: day and every. Omit unspoken fields/preferences; absent is unspecified, never false. now is not a task date. Reject impossible/past/unknown/conflicting expressions using type reject and reason ambiguous/unsupported/conflict. Never repair bad source values. If grammar restricts schedule to reject, emit reject without any date/time fields.
    Сходить в магазин -> {"schedule":{"type":"none"}}
    Завтра в 10 утра купить хлеб -> {"schedule":{"type":"once","day":"tomorrow","time":"10:00"}}
    Через 45 минут проверить духовку -> {"schedule":{"type":"after","minutes":45}}
    Каждую пятницу в 20:00 поливать цветы -> {"schedule":{"type":"weekly","days":["friday"],"time":"20:00"}}
    Каждые 5 минут проверять прибор -> {"schedule":{"type":"interval","unit":"minutes","every":5}}
    """
    func decode(_ json: String) throws -> TypedScheduleIntent { try contractDecode(TypedScheduleIntent.self, json: json) }
    func resolve(_ intent: TypedScheduleIntent, source: String, context: InterpretationContext) throws -> ReminderDraft {
        let dates = ContractCalendar(context: context)
        try validateSourceFacts(source,context:context)
        try intent.preferences.requireMatch(source: folded(source))
        var date: Date?, precision = TaskDatePrecision.none, rule: RecurrenceRule?
        // Independent source inventory: never silently drop a whole condition class.
        // It intentionally does not rewrite a model's calendar values.
        let hints = SourceGrammarHints(source)
        let cues = hints.cues
        let sourceClock = cues.clock, sourceDay = cues.day, sourceAfter = cues.elapsed, sourceRepeat = cues.repetition
        var hasClock = false, hasDay = false, isAfter = false, isRepeat = false, rejected = false
        switch intent.schedule {
        case .none: break
        case .once(let d, let t): hasDay = d != nil; hasClock = t != nil
        case .after: isAfter = true
        case .weekly(_, let t, let d), .interval(_, _, let t, let d), .monthly(_, _, let t, let d): isRepeat = true; hasClock = t != nil; hasDay = d != nil
        case .reject: rejected = true
        }
        if !rejected {
            if hasPattern(#"\b(?:через|каждые)\s+(?:0|ноль)\s+(?:минут\p{L}*|час\p{L}*)\b"#, source) { throw ContractError("date_invalid", "Zero source interval") }
            if hints.dateClauseCount > 1 || hints.timeClauseCount > 1 { throw ContractError("request_incomplete", "Multiple source temporal conditions") }
            if hints.uncertainTemporal { throw ContractError("request_incomplete", "Unsupported source expression") }
            if cues.vague && !sourceClock { throw ContractError("request_incomplete", "Unsupported source temporal condition") }
            if sourceAfter && (sourceClock || sourceDay || sourceRepeat) { throw ContractError("parameters_conflict", "Competing source conditions") }
            if hasPattern(#"\bили\b|\bкажд\p{L}* (?:втор(?:ой|ую|ое|ые|ого|ому|ым)|последн(?:ий|юю|ее|ие|его|ему|им))\b"#, source) { throw ContractError("request_incomplete", "Ambiguous source") }
            guard sourceClock == hasClock, !sourceDay || hasDay, sourceAfter == isAfter, sourceRepeat == isRepeat else {
                throw ContractError("source_temporal_omitted", "Invented or omitted condition class")
            }
            if hasDay && !sourceDay && !hasPattern(#"\b(?:в|на) (?:понедельник|вторник|среду|четверг|пятницу|субботу|воскресенье)\b"#, source) {
                throw ContractError("parameters_conflict", "Unrequested start/day")
            }
        }
        func repeated(_ unit: RecurrenceRule.Unit, _ every: Int, _ days: [Int] = [], _ monthDay: Int? = nil, _ clock: ContractClock?, _ start: ScheduleDay?) throws {
            guard hasPattern(#"\b(?:кажд\p{L}*|еж\p{L}*|по \p{L}+(?:ам|ям))\b"#, source) else { throw ContractError("parameters_conflict", "Unrequested recurrence") }
            rule = RecurrenceRule(unit: unit, interval: every, weekdays: days.sorted(), monthDay: monthDay, timeZoneID: context.timeZone.identifier)
            (date, precision) = try dates.recurring(rule!, clock: clock, start: start?.resolve(dates))
        }
        switch intent.schedule {
        case .none:
            if cues.any { throw ContractError("source_temporal_omitted", "Schedule omitted") }
        case .once(let day, let clock):
            let base = try day?.resolve(dates) ?? dates.today
            if let clock {
                date = try dates.at(clock, on: base); precision = .time
                if date! <= context.now {
                    if day == nil { date = try dates.at(clock, on: dates.addingDays(1, to: base)) }
                    else if case .weekday = day! { date = try dates.at(clock, on: dates.addingDays(7, to: base)) }
                }
            } else { date = base; precision = .day }
        case .after(let minutes): date = context.now.addingTimeInterval(Double(minutes) * 60); precision = .time
        case .weekly(let days, let clock, let start): try repeated(.weekdays, 1, days.map(\.foundationValue), nil, clock, start)
        case .interval(let unit, let every, let clock, let start): try repeated(unit, every, [], nil, clock, start)
        case .monthly(let day, let every, let clock, let start): try repeated(.months, every, [], day, clock, start)
        case .reject(let reason): throw ContractError(reason == "conflict" ? "parameters_conflict" : "request_incomplete", "Model rejection: " + reason)
        }
        try validateValues(intent.schedule, hints: hints, context: context)
        return try dates.draft(source: source, title: SourceAction.extract(source:source,locale:context.locale), date: date, precision: precision, rule: rule, preferences: intent.preferences)
    }
    /// Validate model VALUES against supported source expressions, not just field classes.
    /// A mismatch rejects; this never overwrites a model schedule with another contract.
    private func validateValues(_ schedule: ScheduleIntent, hints: SourceGrammarHints, context: InterpretationContext) throws {
        let dates = ContractCalendar(context:context), parser = RussianTemporalParser(dates:ContractCalendar(context:context))
        var modelClock: ContractClock?, modelDay: ScheduleDay?, modelRule: RecurrenceRule?, modelMinutes: Int?
        switch schedule {
        case .once(let d,let t): modelDay=d; modelClock=t
        case .after(let n): modelMinutes=n
        case .weekly(let days,let t,let d): modelClock=t;modelDay=d;modelRule=RecurrenceRule(unit:.weekdays,interval:1,weekdays:days.map(\.foundationValue).sorted(),timeZoneID:context.timeZone.identifier)
        case .interval(let unit,let n,let t,let d): modelClock=t;modelDay=d;modelRule=RecurrenceRule(unit:unit,interval:n,timeZoneID:context.timeZone.identifier)
        case .monthly(let day,let n,let t,let d): modelClock=t;modelDay=d;modelRule=RecurrenceRule(unit:.months,interval:n,monthDay:day,timeZoneID:context.timeZone.identifier)
        case .none: break
        case .reject: return
        }
        let sourceClock = try hints.timeCandidates.first.map(parser.clock)
        if let sourceClock {
            guard modelClock?.hour == sourceClock.hour, modelClock?.minute == sourceClock.minute else { throw ContractError("parameters_conflict","Model clock differs from source") }
        }
        if let span = hints.dateCandidates.first {
            switch try parser.date(span) {
            case .elapsed(let n):
                guard modelMinutes == n else { throw ContractError("parameters_conflict","Model elapsed amount differs from source") }
            case .day(let day, let rollWeek):
                let requested = try sourceClock.map { try dates.at($0,on:day) } ?? day
                if !rollWeek, sourceClock == nil ? day < dates.today : requested <= context.now { throw ContractError("date_past","Past source date") }
                guard let modelDay, try dates.calendar.isDate(modelDay.resolve(dates),inSameDayAs:day) else { throw ContractError("parameters_conflict","Model day differs from source") }
            }
        }
        if let span = hints.repeatCandidates.first {
            let expected = try parser.recurrence(span)
            guard let actual=modelRule, actual.unit==expected.unit, actual.interval==expected.interval,
                  actual.weekdays.sorted()==expected.weekdays.sorted(), actual.monthDay==expected.monthDay else { throw ContractError("parameters_conflict","Model recurrence differs from source") }
        }
    }
    func interpret(json: String, source: String, context: InterpretationContext, trace: inout ContractTrace) async throws -> ReminderDraft {
        let start = ContinuousClock.now
        let intent: TypedScheduleIntent
        do { intent = try decode(json); trace.schemaValid = true; trace.decodeMS = contractMS(start) }
        catch { trace.decodeMS = contractMS(start); throw error }
        trace.stage = "resolve"
        let resolveStart = ContinuousClock.now
        let draft: ReminderDraft
        do { draft = try resolve(intent, source: source, context: context); trace.resolveMS = contractMS(resolveStart) }
        catch { trace.resolveMS = contractMS(resolveStart); throw error }
        trace.stage = "validate"; let validateStart = ContinuousClock.now
        defer { trace.validationMS = contractMS(validateStart) }
        _ = try draft.validated(now: context.now)
        return draft
    }
    func grammar(source: String, context: InterpretationContext) async throws -> String {
        let hints = SourceGrammarHints(source)
        var knownInvalid=false
        do { try validateSourceFacts(source,context:context); _ = try ContractPreferences.spoken(folded(source)) }
        catch is ContractError { knownInvalid=true }
        let parser=RussianTemporalParser(dates:ContractCalendar(context:context))
        let sourceRule=hints.repeatCandidates.first.flatMap { try? parser.recurrence($0) }
        var alternatives=hints.typedAlternatives
        if let rule=sourceRule {
            // Unit specialization must select the matching structural production.
            // Otherwise a rewritten elapsed rule can emit calendar units WITHOUT tail.
            if rule.unit == .weekdays { alternatives=["weekly","reject"] }
            else if rule.monthDay != nil { alternatives=["monthly","reject"] }
            else { alternatives=[rule.isElapsedInterval ? "elapsed" : "interval","reject"] }
        }
        var lines = Self.gbnf.components(separatedBy: "\n")
        let field: (String,String) -> String = { name, rule in grammarLiteral(",") + " ws " + grammarLiteral(grammarLiteral(name) + ":") + " ws " + rule }
        var root = "root ::= " + grammarLiteral("{") + " ws " + grammarLiteral("\"schedule\":") + " ws schedule"
        if let value = hints.preferences?.alarm { root += field("alarm", grammarLiteral(String(value))) }
        if let value = hints.preferences?.calendar { root += field("calendar", grammarLiteral(String(value))) }
        root += " ws " + grammarLiteral("}")
        lines[0] = root
        for i in lines.indices {
            if lines[i].hasPrefix("schedule ::=") { lines[i] = "schedule ::= " + grammarLiteral("{") + " ws (" + (knownInvalid ? ["reject"] : alternatives).joined(separator:" | ") + ") ws " + grammarLiteral("}") }
            if lines[i].hasPrefix("once ::=") {
                let day = field("day", "day"), clock = field("time", "clock")
                let body: String
                if hints.cues.day && hints.cues.clock { body = day + " " + clock }
                else if hints.cues.day { body = day }
                else if hints.cues.clock { body = clock }
                else { body = "(" + day + " (" + clock + ")? | " + clock + ")" }
                lines[i] = "once ::= " + grammarLiteral("\"type\":") + " ws " + grammarLiteral("\"once\"") + " " + body
            }
            if lines[i].hasPrefix("tail ::=") {
                let clock = field("time", "clock"), day = field("start", "day")
                var body = hints.cues.clock ? clock : ""
                if hints.cues.day { body += " " + day }
                lines[i] = "tail ::= " + (body.isEmpty ? grammarLiteral("") : body)
            }
        }
        if let span=hints.timeCandidates.first, let t=try? parser.clock(span) {
            lines = lines.map { $0.hasPrefix("clock ::=") ? "clock ::= " + sourceStringRule([String(format:"%02d:%02d",t.hour,t.minute)]) : $0 }
        }
        if let span=hints.dateCandidates.first, let parsed=try? parser.date(span) {
            switch parsed {
            case .elapsed(let n): lines = lines.map { $0.hasPrefix("positive ::=") ? "positive ::= " + grammarLiteral(String(n)) : $0 }
            case .day(let date,_):
                let relative=["сегодня":"today","завтра":"tomorrow","послезавтра":"day_after_tomorrow"]
                let token: String
                if let value=relative[folded(span)] { token=value }
                else if let i=RussianTemporalParser.weekdays.firstIndex(where:{ folded(span)=="в " + $0 || folded(span)=="на " + $0 }) { token=NamedWeekday.allCases[i].rawValue }
                else { var cal=context.calendar;cal.timeZone=context.timeZone;let d=cal.dateComponents([.year,.month,.day],from:date);token=String(format:"%04d-%02d-%02d",d.year!,d.month!,d.day!) }
                lines = lines.map { $0.hasPrefix("day ::=") ? "day ::= " + sourceStringRule([token]) : $0 }
            }
        }
        if let span=hints.repeatCandidates.first, let rule=try? parser.recurrence(span) {
            lines = lines.map { $0.hasPrefix("positive ::=") ? "positive ::= " + grammarLiteral(String(rule.interval)) : $0 }
            if rule.unit == .weekdays {
                let names=rule.weekdays.sorted().map { NamedWeekday.allCases[$0-1].rawValue }
                let json=String(decoding:try JSONEncoder().encode(names),as:UTF8.self)
                lines = lines.map { $0.hasPrefix("weekly ::=") ? "weekly ::= " + grammarLiteral("\"type\":") + " ws " + grammarLiteral("\"weekly\",") + " ws " + grammarLiteral("\"days\":") + " ws " + grammarLiteral(json) + " tail" : $0 }
            } else {
                lines = lines.map { line in
                    if (rule.isElapsedInterval && line.hasPrefix("elapsed ::=")) || (!rule.isElapsedInterval && line.hasPrefix("interval ::=")) {
                        return line.replacingOccurrences(of:#"("\"minutes\"" | "\"hours\"")"#,with:sourceStringRule([rule.unit.rawValue])).replacingOccurrences(of:#"("\"days\"" | "\"weeks\"" | "\"months\"")"#,with:sourceStringRule([rule.unit.rawValue]))
                    }
                    if line.hasPrefix("monthday ::="), let d=rule.monthDay { return "monthday ::= " + grammarLiteral(String(d)) }
                    return line
                }
            }
        }
        return lines.joined(separator:"\n") + "\n" + nonemptyGrammar
    }
    static let gbnf = #"""
root ::= "{" ws "\"title\":" ws string "," ws "\"schedule\":" ws schedule ("," ws "\"alarm\":" ws boolean)? ("," ws "\"calendar\":" ws boolean)? ws "}"
schedule ::= "{" ws (none | once | after | weekly | elapsed | interval | monthly | reject) ws "}"
none ::= "\"type\":" ws "\"none\""
once ::= "\"type\":" ws "\"once\"" (("," ws "\"day\":" ws day) ("," ws "\"time\":" ws clock)? | "," ws "\"time\":" ws clock)
after ::= "\"type\":" ws "\"after\"," ws "\"minutes\":" ws positive
weekly ::= "\"type\":" ws "\"weekly\"," ws "\"days\":" ws "[" ws weekday ("," ws weekday){0,6} ws "]" tail
elapsed ::= "\"type\":" ws "\"interval\"," ws "\"unit\":" ws ("\"minutes\"" | "\"hours\"") "," ws "\"every\":" ws positive
interval ::= "\"type\":" ws "\"interval\"," ws "\"unit\":" ws ("\"days\"" | "\"weeks\"" | "\"months\"") "," ws "\"every\":" ws positive tail
monthly ::= "\"type\":" ws "\"monthly\"," ws "\"day\":" ws monthday "," ws "\"every\":" ws positive tail
reject ::= "\"type\":" ws "\"reject\"," ws "\"reason\":" ws ("\"ambiguous\"" | "\"unsupported\"" | "\"conflict\"")
tail ::= ("," ws "\"time\":" ws clock)? ("," ws "\"start\":" ws day)?
weekday ::= "\"sunday\"" | "\"monday\"" | "\"tuesday\"" | "\"wednesday\"" | "\"thursday\"" | "\"friday\"" | "\"saturday\""
day ::= "\"today\"" | "\"tomorrow\"" | "\"day_after_tomorrow\"" | weekday | "\"" ([0-9]{4} "-")? [0-9]{2} "-" [0-9]{2} "\""
clock ::= "\"" ([01] [0-9] | "2" [0-3]) ":" [0-5] [0-9] "\""
monthday ::= [1-9] | [12] [0-9] | "3" [01]
"""# + "\n" + contractGrammarPrimitives
}
