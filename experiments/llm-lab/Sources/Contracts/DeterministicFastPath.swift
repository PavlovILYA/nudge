import Foundation

enum DeterministicDecision: Sendable {
    case draft(ReminderDraft)
    case rejected(ContractError)
    case needsLLM(String)
}

/// Experimental routing only. Never calls a model, persists a reminder, or
/// consults a dataset. Coverage failures must not become semantic refusals.
struct DeterministicFastPath: Sendable {
    let id = "deterministic-spans-v1"

    func interpret(source: String, context: InterpretationContext) throws -> DeterministicDecision {
        let hints=SourceGrammarHints(source)
        // Literal/quoted temporal text needs interpretation, not blind subtraction.
        guard !hasPattern(#"[«»\"“”„‘’]"#,source) else { return .needsLLM("quoted_source") }
        do {
            _ = try ContractPreferences.spoken(folded(source))
            try validateSourceFacts(source,context:context)
        } catch let error as ContractError {
            if ["date_invalid","date_past","parameters_conflict"].contains(error.code) {
                return .rejected(error)
            }
            let alternatives=hints.dateCandidates + hints.timeCandidates
            if error.code == "request_incomplete",
               hints.dateClauseCount>1 || hints.timeClauseCount>1,
               alternatives.contains(where:{hasPattern(#"\bили\b"#,$0)}) {
                return .rejected(error)
            }
            // Unsupported recurrence/wording may be a parser coverage gap. Even
            // if the current LLM contract rejects it, routing is not a proven refusal.
            return .needsLLM("source_coverage:" + error.code)
        }
        guard !hints.uncertainTemporal,
              !(hints.cues.day || hints.cues.elapsed) || !hints.dateCandidates.isEmpty,
              !hints.cues.clock || !hints.timeCandidates.isEmpty,
              !hints.cues.repetition || !hints.repeatCandidates.isEmpty else {
            return .needsLLM("missing_source_candidate")
        }
        do {
            let action=try SourceAction.extract(source:source,locale:context.locale)
            // Reuse the existing conservative action-confidence guard. Numerals,
            // unknown conditions and non-infinitive commands may route to the LLM.
            guard (hints.unnamedAlarm && action == "Будильник") || LLMReminderIntent.confidentlyUndated(action) else {
                return .needsLLM("action_not_unambiguous")
            }
            let fields=["dateText":hints.dateCandidates.first,"timeText":hints.timeCandidates.first,
                        "repeatText":hints.repeatCandidates.first,"preferenceText":hints.preferenceCandidates.first].compactMapValues { $0 }
            // Internal deterministic representation, never labelled as model JSON.
            let json=String(decoding:try JSONSerialization.data(withJSONObject:fields,options:.sortedKeys),as:UTF8.self)
            let spans=TemporalSpansContract()
            let draft=try spans.resolve(spans.decode(json),source:source,context:context)
            _ = try draft.validated(now:context.now)
            return .draft(draft)
        } catch let error as ContractError {
            // Grounding/resolver failures cannot prove the command itself invalid.
            return .needsLLM("resolver_coverage:" + error.code)
        }
    }
}
