import Foundation

/// Action is source data, not a second language-generation task. Shared only by
/// experimental contracts; the production Flat interpreter remains untouched.
enum SourceAction {
    static func extract(source: String, locale: Locale) throws -> String {
        let hints = SourceGrammarHints(source)
        return try removing(hints.dateCandidates + hints.timeCandidates + hints.repeatCandidates + hints.preferenceCandidates,
                            from: source, locale: locale)
    }
    static func removing(_ spans: [String], from source: String, locale: Locale) throws -> String {
        let normalized = RuleBasedInterpreter.normalizedTranscript(source)
            .replacingOccurrences(of: #"\s+"#, with: " ", options: .regularExpression)
        guard spans.isEmpty || !hasPattern(#"[«»\"“”„‘’]"#, normalized) else {
            throw ContractError("request_incomplete", "Quoted temporal/control action needs clarification")
        }
        var occupied = IndexSet()
        for span in spans {
            let value = folded(span)
            guard !value.isEmpty else { throw ContractError("span_ungrounded", "Empty span") }
            // Match on the original UTF16 string, preserving action case, ё and emoji.
            let literal = NSRegularExpression.escapedPattern(for: value).replacingOccurrences(of:"е",with:"[её]")
            let regex = try NSRegularExpression(pattern: #"(?<![\p{L}\p{N}_])"# + literal + #"(?![\p{L}\p{N}_])"#, options:.caseInsensitive)
            let matches = regex.matches(in:normalized,range:NSRange(normalized.startIndex...,in:normalized))
            guard matches.count == 1, let match = matches.first else { throw ContractError("span_ungrounded", "Span missing or repeated: " + span) }
            let indices = IndexSet(integersIn:match.range.location..<NSMaxRange(match.range))
            guard occupied.intersection(indices).isEmpty else { throw ContractError("parameters_conflict", "Overlapping spans") }
            occupied.formUnion(indices)
        }
        var residual = normalized
        for range in occupied.rangeView.reversed() {
            if let r = Range(NSRange(location:range.lowerBound,length:range.count),in:residual) { residual.replaceSubrange(r,with:" ") }
        }
        residual = residual.replacingOccurrences(of:#"(?:[,;]\s*(?:но|и|а)?|\s+(?:но|и|а))\s*$"#,with:"",options:[.regularExpression,.caseInsensitive])
        let action = RuleBasedInterpreter().cleanTitle(residual,locale:locale)
        guard !action.isEmpty else { throw ContractError("title_missing", "Missing source action") }
        guard !TemporalCueInventory(action).any, !SourceGrammarHints(action).uncertainTemporal else {
            throw ContractError("source_temporal_omitted", "Temporal condition remains inside action")
        }
        return folded(action) == "поставь будильник" ? "Будильник" : action
    }
}

/// Shared experimental safety checks on explicit source facts, before a model's
/// reject/repair can obscure an impossible date, DST gap or unsupported ordinal.
func validateSourceFacts(_ source: String, context: InterpretationContext) throws {
    let hints=SourceGrammarHints(source), dates=ContractCalendar(context:context)
    let parser=RussianTemporalParser(dates:dates)
    if hints.cues.elapsed && (hints.cues.day || hints.cues.clock || hints.cues.repetition) { throw ContractError("parameters_conflict","Competing source conditions") }
    if hasPattern(#"\bкажд\p{L}*\s+(?:втор(?:ой|ую|ое|ые|ого|ому|ым)|последн(?:ий|юю|ее|ие|его|ему|им))\b"#,source) { throw ContractError("recurrence_unsupported","Ordinal weekday recurrence") }
    if hasPattern(#"\bили\b"#,source), hints.cues.any { throw ContractError("request_incomplete","Alternative source conditions") }
    let clock=try hints.timeCandidates.first.map(parser.clock)
    if let span=hints.dateCandidates.first {
        switch try parser.date(span) {
        case .elapsed: break
        case .day(let day,let rollWeek):
            let requested=try clock.map { try dates.at($0,on:day) } ?? day
            if !rollWeek, !hints.cues.repetition, clock == nil ? day < dates.today : requested <= context.now { throw ContractError("date_past","Past source date") }
        }
    }
    if let span=hints.repeatCandidates.first { _ = try parser.recurrence(span) }
}
