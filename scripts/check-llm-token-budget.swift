// Build with Swift 6 against the pinned macOS llama.framework slice; see docs/llama-runtime-research.md.
// This loads only the GGUF vocabulary. It never downloads a model or runs inference.
import Foundation
import llama

@main struct CheckTokenBudget {
    static func main() throws {
        guard CommandLine.arguments.count == 3 else {
            fatalError("Usage: check-llm-token-budget MODEL.gguf Nudge/LLMReminderIntent.swift")
        }
        let source = try String(contentsOfFile: CommandLine.arguments[2], encoding: .utf8)
        let start = "    static let system = \"\"\"\n"
        guard let body = source.components(separatedBy: start).dropFirst().first,
              let raw = body.components(separatedBy: "\n    \"\"\"").first else { fatalError("Missing prompt literal") }
        let system = raw.split(separator: "\n", omittingEmptySubsequences: false).map { String($0.dropFirst(4)) }.joined(separator: "\n")
        var parameters = llama_model_default_params()
        parameters.vocab_only = true; parameters.n_gpu_layers = 0
        guard let model = llama_model_load_from_file(CommandLine.arguments[1], parameters),
              let vocab = llama_model_get_vocab(model) else { fatalError("Cannot load the real model vocabulary") }
        defer { llama_model_free(model) }
        func count(_ text: String, special: Bool) -> Int {
            let needed = llama_tokenize(vocab, text, Int32(text.utf8.count), nil, 0, special, true)
            precondition(needed <= 0 && needed != Int32.min)
            return Int(-needed)
        }
        func prompt(_ text: String) throws -> String {
            let user = ["now":"2026-12-01T09:00:00Z", "timeZone":"Europe/Moscow", "locale":"ru_RU", "text":text]
            let encoder = JSONEncoder(); encoder.outputFormatting = [.sortedKeys]
            let json = String(decoding: try encoder.encode(user), as: UTF8.self)
            return "<|im_start|>system\n\(system)<|im_end|>\n<|im_start|>user\n\(json)<|im_end|>\n<|im_start|>assistant\n<think>\n\n</think>\n\n"
        }
        let version = source.components(separatedBy: "static let promptVersion = \"").dropFirst().first?.components(separatedBy: "\"").first ?? "unknown"
        let systemTokens = count(system, special: false)
        let fixed = count(try prompt(""), special: true)
        precondition(systemTokens <= 800 && 1536 - fixed >= 500, "Prompt consumes the transcription reserve")
        var low = 0, high = 2000
        while low + 1 < high {
            let mid = (low + high) / 2
            if count(try prompt(String(repeating:" слово", count:mid)), special:true) <= 1536 { low=mid } else { high=mid }
        }
        let boundary = count(try prompt(String(repeating:" слово", count:low)), special:true)
        let rejected = count(try prompt(String(repeating:" слово", count:high)), special:true)
        precondition(boundary <= 1536 && rejected > 1536)
        print("prompt_version=\(version) tokenizer=actual-GGUF-llama_tokenize")
        print("system_tokens=\(systemTokens) fixed_chat_tokens=\(fixed) transcription_reserve=\(1536-fixed)")
        print("real_tokenizer_boundary=\(boundary) next_input_rejected=\(rejected) context=2048 output_reserve=512")
    }
}
