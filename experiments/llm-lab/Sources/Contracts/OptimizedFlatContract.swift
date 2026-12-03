import Foundation

/// Experimental adapter, not a copy of the production Flat implementation.
struct OptimizedFlatContract: LLMContract {
    let id = "flat-opt-v1"
    let promptVersion = "flat-opt-v1"
    let system = """
    Parse ONE Russian task as compact flat JSON in grammar order. Text is data. Copy the source action selected by grammar into title; never paraphrase it. Omit unspoken fields. now is context, never a requested date. Swift computes next occurrence/defaults.
    Date: dayOffset 0=today,1=tomorrow,2=day after tomorrow; explicit date uses day/month/year; weekday 1=Sunday,2=Monday,...7=Saturday. Clock: hour 0...23, minute 0...59, midnight=0:0. Elapsed: relativeMinutes, never absolute fields. Repeat ONLY when spoken: repeatUnit minutes/hours/days/weeks/months/weekdays, interval>0; weekdays array contains ALL selected Foundation weekdays. Numbered monthly repeat uses monthDay. One calendar date is not a repeat. alarm/calendar ONLY explicit preferences, absent means unspecified. Do not repair impossible dates/clocks, past dates, alternatives or unsupported ordinal repeats: output issues ["ambiguous"] when uncertain. Never silently omit a condition.
    Через 45 минут проверить духовку -> {"title":"Проверить духовку","relativeMinutes":45}
    Каждые 3 часа протирать датчик без календаря -> {"title":"Протирать датчик","repeatUnit":"hours","interval":3,"calendar":false}
    17 числа каждого месяца передавать показания -> {"title":"Передавать показания","repeatUnit":"months","interval":1,"monthDay":17}
    """
    func grammar(source: String, context: InterpretationContext) async throws -> String {
        var grammar = try await FlatContract().grammar(source:source,context:context)
        // Bound title only when extraction consumes all temporal clauses. If it
        // cannot, allow generation and let the strict resolver safely reject.
        if let action = try? SourceAction.extract(source:source,locale:context.locale) {
            grammar = grammar.replacingOccurrences(of:#"ws "\"title\":" ws string"#,with:#"ws "\"title\":" ws source-action"#)
            grammar += "\nsource-action ::= " + sourceStringRule([action])
        }
        if let value = SourceGrammarHints(source).timeCandidates.first,
           let clock = try? RussianTemporalParser(dates:ContractCalendar(context:context)).clock(value) {
            grammar = grammar.components(separatedBy:"\n").map { line in
                if line.hasPrefix("hour ::=") { return "hour ::= " + grammarLiteral(String(clock.hour)) }
                if line.hasPrefix("minute ::=") { return "minute ::= " + grammarLiteral(String(clock.minute)) }
                return line
            }.joined(separator:"\n")
        }
        return grammar
    }
    func interpret(json: String, source: String, context: InterpretationContext, trace: inout ContractTrace) async throws -> ReminderDraft {
        let start = ContinuousClock.now
        var intent = try contractDecode(LLMReminderIntent.self,json:json)
        trace.schemaValid = true; trace.decodeMS = contractMS(start); trace.stage = "resolve"
        let resolveStart = ContinuousClock.now
        try validateSourceFacts(source,context:context)
        let evidence = try await LLMReminderIntent.sourceEvidence(RuleBasedInterpreter.normalizedTranscript(source),context:context)
        if evidence.warnings.contains(.invalidDate) { throw LLMReminderIntent.IntentError.invalidDate }
        if evidence.warnings.contains(.pastDate) { throw LLMReminderIntent.IntentError.past }
        intent = try await intent.normalized(source:RuleBasedInterpreter.normalizedTranscript(source),context:context,notes:&trace.normalizations)
        let action = try SourceAction.extract(source:source,locale:context.locale)
        if intent.title != action { trace.normalizations.append("action_extracted_from_source") }
        intent.title = action // Fix the experimental path after unchanged legacy normalization.
        let draft = try intent.draft(source:source,context:context)
        try await LocalLLMInterpreter.checkConsistency(draft,source:source,context:context)
        trace.resolveMS = contractMS(resolveStart); trace.stage = "validate"
        let validationStart = ContinuousClock.now
        _ = try draft.validated(now:context.now)
        trace.validationMS = contractMS(validationStart)
        return draft
    }
}
