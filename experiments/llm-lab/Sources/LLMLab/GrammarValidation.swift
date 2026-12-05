import Foundation
#if LLM_LAB_NATIVE
import llama
#endif

struct GrammarCheckCounts {
    var parsed = 0
    var skipped = 0
    var negativeTests = 0
    var parsedByContract: [String: Int] = [:]
    var skippedByContract: [String: Int] = [:]
}

/// Initialize and immediately free the pinned engine's grammar sampler. No model,
/// vocabulary, backend initialization, or sampling operation is needed.
/// At ba16f3f8c9ba560657c211d507039c3856d38d05, initialization stores nil vocab;
/// ordinary GBNF parsing and free never dereference it. Named token expressions
/// requiring vocabulary lookup fail parsing safely. Never accept/apply this sampler.
/// https://github.com/ggml-org/llama.cpp/blob/ba16f3f8c9ba560657c211d507039c3856d38d05/src/llama-sampler.cpp
/// https://github.com/ggml-org/llama.cpp/blob/ba16f3f8c9ba560657c211d507039c3856d38d05/src/llama-grammar.cpp
func validateGBNF(_ grammar: String) throws {
#if LLM_LAB_NATIVE
    // Empty strings create a successful empty sampler in llama.cpp. Embedded NUL
    // would truncate the C string and could silently hide an invalid suffix.
    guard !grammar.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
          !grammar.utf8.contains(0) else {
        throw LabError("GBNF must be nonempty and contain no embedded NUL")
    }
    guard let sampler = grammar.withCString({ llama_sampler_init_grammar(nil, $0, "root") }) else {
        throw LabError("Pinned llama.cpp rejected GBNF; see engine parser diagnostics")
    }
    llama_sampler_free(sampler)
#else
    throw LabError("Grammar checking requires the pinned framework: use grammar-check --mode native (no GGUF needed)")
#endif
}

/// Validate actual generated grammars for the original regression cases only.
/// This entry point deliberately never invokes model verification or generation.
@discardableResult
func runGrammarChecks(root: URL) async throws -> GrammarCheckCounts {
#if LLM_LAB_NATIVE
    var counts = GrammarCheckCounts()
    // Check the real parser and the wrapper's C-string guards before the suite.
    try validateGBNF("root ::= \"ok\"\n")
    let invalid: [(String, String)] = [
        ("invalid production", "root ::= (\n"),
        ("undefined rule reference", "root ::= missing-rule\n"),
        ("empty grammar", ""),
        ("whitespace-only grammar", " \n\t"),
        ("embedded NUL", "root ::= \"ok\"\n\0invalid suffix")
    ]
    for (name, grammar) in invalid {
        var rejected = false
        do { try validateGBNF(grammar) }
        catch { rejected = true }
        guard rejected else { throw LabError("Grammar negative test unexpectedly accepted: " + name) }
        counts.negativeTests += 1
    }
    print("PASS: pinned-engine grammar controls (valid=1 rejected=\(counts.negativeTests))")

    let decoder = JSONDecoder()
    let dataset = try decoder.decode(Dataset.self, from: Data(contentsOf: root.appendingPathComponent("Datasets/regression.json")))
    let fixtures = try decoder.decode([String: Fixture].self, from: Data(contentsOf: root.appendingPathComponent("Fixtures/flat.json")))
    try dataset.validate(fixtures: fixtures)
    guard dataset.cases.count == 51 else { throw LabError("Grammar check expects the original 51-case regression dataset") }
    for name in ["flat", "flat-opt", "typed", "spans"] {
        let contract = try labContract(name)
        counts.parsedByContract[name] = 0
        counts.skippedByContract[name] = 0
        for item in dataset.cases {
            let context = try item.context()
            let source = RuleBasedInterpreter.normalizedTranscript(item.text)
            let grammar: String
            do {
                grammar = try await contract.grammar(source: source, context: context)
            } catch let error as LLMReminderIntent.IntentError where name == "flat" || name == "flat-opt" {
                // Frozen Flat can reject source evidence before grammar creation.
                // This is neither generated GBNF nor an engine parser pass.
                counts.skipped += 1
                counts.skippedByContract[name, default: 0] += 1
                print("SKIP: source preflight contract=\(name) case=\(item.id) code=\(error.code); no grammar generated or parsed")
                continue
            } catch {
                throw LabError("Grammar generation failed contract=\(name) case=\(item.id): \(error)")
            }
            do { try validateGBNF(grammar) }
            catch { throw LabError("Grammar validation failed contract=\(name) case=\(item.id): \(error)") }
            counts.parsed += 1
            counts.parsedByContract[name, default: 0] += 1
        }
        print("PASS: generated GBNF contract=\(name) parsed=\(counts.parsedByContract[name, default: 0]) preflightSkipped=\(counts.skippedByContract[name, default: 0])")
    }
    print("PASS: grammar checks parsed=\(counts.parsed) preflightSkipped=\(counts.skipped) negativeTests=\(counts.negativeTests); no model loaded")
    return counts
#else
    throw LabError("Grammar checking requires the pinned framework: use grammar-check --mode native (no GGUF needed)")
#endif
}
