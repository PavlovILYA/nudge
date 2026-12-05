import Foundation

/// Control: production prompt, grammar, normalization and final draft path unchanged.
struct FlatContract: LLMContract {
    let id = "flat-0.6.0.6"
    let promptVersion = LocalLLMInterpreter.promptVersion
    var system: String { LocalLLMInterpreter.system }
    func grammar(source: String, context: InterpretationContext) async throws -> String {
        let source = RuleBasedInterpreter.normalizedTranscript(source)
        return try await LocalLLMInterpreter.grammar(for: source, evidence: LLMReminderIntent.sourceEvidence(source, context: context))
    }
    func interpret(json: String, source: String, context: InterpretationContext, trace: inout ContractTrace) async throws -> ReminderDraft {
        try await LocalLLMInterpreter { _,_,_ in json }.interpret(text: source, context: context)
    }
}
func labContract(_ name: String) throws -> any LLMContract {
    switch name {
    case "flat-semantic": SemanticFlatContract()
    case "flat": FlatContract()
    case "flat-opt": OptimizedFlatContract()
    case "typed": TypedScheduleContract()
    case "spans": TemporalSpansContract()
    default: throw ContractError("contract_unknown", name)
    }
}
