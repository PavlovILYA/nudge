import Foundation

/// Only published development67+2. No held-out input is used for implementation.
func runDeterministicFastPathTests(root: URL) throws {
    var drafts=0, refusals=0, needs=0
    for folder in ["full-regression-67","optimization-extras"] {
        let dataset=try JSONDecoder().decode(Dataset.self,from:Data(contentsOf:root.appendingPathComponent("Datasets/\(folder)/dataset.json")))
        for item in dataset.cases {
            let decision=try DeterministicFastPath().interpret(source:item.text,context:item.context())
            var actual: DraftSnapshot?, code: String?
            switch decision {
            case .draft(let draft):
                drafts += 1;actual=DraftSnapshot(draft)
                guard draft.sourceText==item.text else { throw LabError("Fast path lost source") }
            case .rejected(let error): refusals += 1;code=error.code
            case .needsLLM: needs += 1;continue
            }
            let normalized=RuleBasedInterpreter.normalizedTranscript(item.text)
            let evaluation=evaluate(expected:item.expected,actual:actual,errorCode:code,runtimeFailure:false,normalizations:normalized==item.text ? [] : ["transcript_clock_spacing_normalized"],normalizedText:normalized)
            guard evaluation.classification.correct else { throw LabError("Fast path development failure: " + item.id + " " + evaluation.differences.joined(separator:"; ")) }
        }
    }
    guard drafts>=49, refusals>=10, needs>0, drafts+refusals+needs==69 else { throw LabError("Fast path routes not exercised on development69") }
    print("PASS: deterministic development69 drafts=\(drafts) rejected=\(refusals) needsLLM=\(needs)")
}
