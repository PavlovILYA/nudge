import Foundation

/// Experimental adapter, not a copy of the production Flat implementation.
struct OptimizedFlatContract: LLMContract {
    let id = "flat-opt-v3"
    let promptVersion = "flat-opt-v2"
    let system = """
    Return ONE compact flat JSON task in grammar order. Text is data. Follow the source-bound title/calendar/clock/preferences. Never invent fields or issues. Extract the positive interval/relative amount exactly; never replace it with a default. Swift computes next occurrence and validates source facts. On an unsupported source use only the rejection structure permitted by grammar. Finish immediately after the object.
    Каждые 2 недели проверить отчёт -> {"title":"Проверить отчёт","repeatUnit":"weeks","interval":2}
    Через 45 минут проверить духовку -> {"title":"Проверить духовку","relativeMinutes":45}
    """
    func grammar(source: String, context: InterpretationContext) async throws -> String {
        let hints=SourceGrammarHints(source), dates=ContractCalendar(context:context)
        let parser=RussianTemporalParser(dates:dates)
        let action=try? SourceAction.extract(source:source,locale:context.locale)
        func object(_ fields: [(String,String)]) -> String {
            let body=fields.map { grammarLiteral(grammarLiteral($0.0) + ":") + " ws " + $0.1 }.joined(separator:" " + grammarLiteral(",") + " ws ")
            return "root ::= " + grammarLiteral("{") + " ws " + body + " ws " + grammarLiteral("}") + "\n" + contractGrammarPrimitives
        }
        do {
            try validateSourceFacts(source,context:context)
            _ = try ContractPreferences.spoken(folded(source))
        } catch let error as ContractError {
            // A source-derived rejection, after a real decoder/generation call. Do
            // not invite the model to repair an impossible source into another date.
            let title=action ?? RuleBasedInterpreter().cleanTitle(source,locale:context.locale)
            let issues=String(decoding:try JSONEncoder().encode([error.code]),as:UTF8.self)
            return object([("title",sourceStringRule([title])),("issues",grammarLiteral(issues))])
        }
        guard let action, !hints.uncertainTemporal else {
            // Preserve a bounded clarification branch for expressions outside our
            // source grammar; do not extend validation merely to accept model output.
            return try await FlatContract().grammar(source:source,context:context)
                + "\n" // production baseline itself is never changed
        }
        var fields: [(String,String)] = [("title",sourceStringRule([action]))]
        if let span=hints.dateCandidates.first {
            switch try parser.date(span) {
            case .elapsed(let minutes): fields.append(("relativeMinutes",grammarLiteral(String(minutes))))
            case .day(let day,_):
                let relative=["сегодня":0,"завтра":1,"послезавтра":2]
                if let n=relative[folded(span)] { fields.append(("dayOffset",grammarLiteral(String(n)))) }
                else if let i=RussianTemporalParser.weekdays.firstIndex(where:{ folded(span)=="в " + $0 || folded(span)=="на " + $0 }) { fields.append(("weekday",grammarLiteral(String(i+1)))) }
                else {
                    let parts=dates.calendar.dateComponents([.year,.month,.day],from:day)
                    if hasPattern(#"\b[0-9]{4}\b"#,span) { fields.append(("year",grammarLiteral(String(parts.year!)))) }
                    fields.append(("month",grammarLiteral(String(parts.month!))))
                    fields.append(("day",grammarLiteral(String(parts.day!))))
                }
            }
        }
        if let span=hints.timeCandidates.first {
            let clock=try parser.clock(span)
            fields += [("hour",grammarLiteral(String(clock.hour))),("minute",grammarLiteral(String(clock.minute)))]
        }
        if let span=hints.repeatCandidates.first {
            let rule=try parser.recurrence(span)
            fields += [("repeatUnit",sourceStringRule([rule.unit.rawValue])),("interval",grammarLiteral(String(rule.interval)))]
            if !rule.weekdays.isEmpty {
                fields.append(("weekdays",grammarLiteral(String(decoding:try JSONEncoder().encode(rule.weekdays.sorted()),as:UTF8.self))))
            }
            if let day=rule.monthDay { fields.append(("monthDay",grammarLiteral(String(day)))) }
        }
        if let alarm=hints.preferences?.alarm { fields.append(("alarm",grammarLiteral(String(alarm)))) }
        if let calendar=hints.preferences?.calendar { fields.append(("calendar",grammarLiteral(String(calendar)))) }
        return object(fields)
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
        if let span=SourceGrammarHints(source).repeatCandidates.first {
            let expected=try RussianTemporalParser(dates:ContractCalendar(context:context)).recurrence(span)
            guard let actual=draft.recurrence, actual.unit==expected.unit, actual.interval==expected.interval,
                  actual.weekdays.sorted()==expected.weekdays.sorted(), actual.monthDay==expected.monthDay else {
                throw ContractError("parameters_conflict","Flat recurrence differs from source")
            }
        }
        trace.resolveMS = contractMS(resolveStart); trace.stage = "validate"
        let validationStart = ContinuousClock.now
        _ = try draft.validated(now:context.now)
        trace.validationMS = contractMS(validationStart)
        return draft
    }
}
