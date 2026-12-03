import Foundation
import Darwin
import OSLog
import os
import llama

/// Owns the native model on its actor executor, away from SwiftUI's main actor.
actor LlamaRuntime {
    static let shared = LlamaRuntime()

    enum Failure: LocalizedError, Equatable {
        case busy, memoryPressure, load, context, promptTooLong, grammar, decode, timeout, outputLimit, invalidUTF8

        var errorDescription: String? {
            switch self {
            case .busy: String(localized: "Another local analysis is still stopping. Retry after it finishes.")
            case .memoryPressure: String(localized: "Memory pressure interrupted model setup. Retry or use rule-based parsing.")
            case .load: String(localized: "The downloaded model could not be loaded.")
            case .context: String(localized: "The local model could not allocate its working memory.")
            case .promptTooLong: String(localized: "The reminder is too long for the local model.")
            case .grammar: String(localized: "The local model's output grammar is invalid.")
            case .decode: String(localized: "The local model could not process this reminder.")
            case .timeout: String(localized: "The local model took too long to respond.")
            case .outputLimit: String(localized: "The local model's response exceeded its limit.")
            case .invalidUTF8: String(localized: "The local model returned invalid text.")
            }
        }
    }

    nonisolated let control = LLMRuntimeControl()
    private var loadedForAttempt: UUID?
    private let logger = Logger(subsystem: "Nudge", category: "LocalInference")
    private var model: OpaquePointer?
    private var context: OpaquePointer?
    private var loadedURL: URL?
    private var backendInitialized = false

    struct UnloadObservation: Sendable { let attemptID: UUID?; let memory: LLMMemorySample }
    @discardableResult func unload() -> UnloadObservation {
        let previousPhase = control.currentPhase
        control.phase(.releasing)
        let owner = loadedForAttempt
        if let context { llama_free(context) }
        if let model { llama_model_free(model) }
        context = nil; model = nil; loadedURL = nil; loadedForAttempt = nil
        let sample = LLMMemorySample.capture("after_unload")
        control.phase(control.currentID == nil ? .idle : previousPhase)
        return UnloadObservation(attemptID: owner, memory: sample)
    }

    func releaseAfterPressure(for attemptID: UUID) -> UnloadObservation? {
        // This actor method cannot run until a synchronous native call has returned.
        guard loadedForAttempt == attemptID else { return nil }
        return unload()
    }

    func generate(modelURL: URL, system: String, user: String, grammar: String) async throws -> String {
        try await generateResult(modelURL: modelURL, system: system, user: user, grammar: grammar).text
    }

    func generateResult(modelURL: URL, system: String, user: String, grammar: String, sampling: LLMSampling = .greedy, attemptID: UUID = UUID()) async throws -> LLMGeneration {
        guard control.begin(attemptID) else { throw Failure.busy }
        defer { control.finish() }
        var metrics = LLMMetrics()
        metrics.sampler = sampling.rawValue
        metrics.memory.append(.capture("before_load"))
        metrics.coldStart = loadedURL != modelURL || context == nil
        var bytes = [UInt8]()
        let started = ContinuousClock.now
        do {
            let text = try generateNative(modelURL: modelURL, system: system, user: user, grammar: grammar, sampling: sampling, metrics: &metrics, output: &bytes)
            let pressure = control.pressure()
            metrics.warnings = pressure.samples; metrics.memoryWarningCount = pressure.count
            metrics.memory.append(.capture("after_generation"))
            if pressure.count > 0 {
                metrics.memory.append(unload().memory)
                metrics.recovery = "completed_then_unloaded_no_retry"
            }
            metrics.modelRetained = model != nil; metrics.runtimeState = .idle
            metrics.totalMS = LLMMetrics.milliseconds(since: started)
            if let resident = Self.residentMB() { metrics.residentMB = max(metrics.residentMB ?? resident, resident) }
            return LLMGeneration(text: text, metrics: metrics)
        } catch {
            control.phase(.cancelling)
            let pressure = control.pressure()
            metrics.warnings = pressure.samples; metrics.memoryWarningCount = pressure.count
            metrics.memory.append(.capture("failed_native_operation"))
            metrics.memory.append(unload().memory) // A failed native context is never reused.
            metrics.recovery = pressure.count > 0 ? "no_automatic_retry_without_verified_memory_budget" : "unloaded_after_failure_no_retry"
            metrics.modelRetained = model != nil; metrics.runtimeState = .idle
            metrics.totalMS = LLMMetrics.milliseconds(since: started)
            if let resident = Self.residentMB() { metrics.residentMB = max(metrics.residentMB ?? resident, resident) }
            // Never send raw native errors, generated JSON or prompt fragments to OSLog.
            let code = error is CancellationError ? "cancelled" : (error as? LLMReminderIntent.IntentError)?.code ?? (error as? Failure).map { "runtime_" + String(describing: $0) } ?? "runtime_unknown"
            metrics.termination = metrics.termination ?? code
            if !(error is CancellationError) { logger.error("Inference failed code=\(code, privacy: .public) resident_mb=\(metrics.residentMB.map(String.init) ?? "unavailable", privacy: .public)") }
            throw LLMGenerationFailure(code: code, message: (error as? LocalizedError)?.errorDescription ?? String(localized: "The local model could not process this reminder."), metrics: metrics, partialJSON: String(bytes: bytes, encoding: .utf8))
        }
    }

    private nonisolated static func nativeLogCallback() -> ggml_log_callback {
        { _, _, _ in }
    }

    private nonisolated static func residentMB() -> UInt64? {
        var info = mach_task_basic_info()
        var count = mach_msg_type_number_t(MemoryLayout<mach_task_basic_info>.size / MemoryLayout<integer_t>.size)
        let capacity = Int(count)
        let status = withUnsafeMutablePointer(to: &info) {
            $0.withMemoryRebound(to: integer_t.self, capacity: capacity) {
                task_info(mach_task_self_, task_flavor_t(MACH_TASK_BASIC_INFO), $0, &count)
            }
        }
        return status == KERN_SUCCESS ? UInt64(info.resident_size) / 1_048_576 : nil
    }

    private func generateNative(modelURL: URL, system: String, user: String, grammar: String, sampling: LLMSampling, metrics: inout LLMMetrics, output: inout [UInt8]) throws -> String {
        let started = ContinuousClock.now
        metrics.loadMS = 0 // Reused model. A failed cold load also records its elapsed time.
        let deadline = started.advanced(by: .seconds(60))
        defer { logger.info("Inference total: \(String(describing: started.duration(to: .now)), privacy: .public)") }
        try checkBudget(deadline)
        guard system.utf8.count + user.utf8.count <= 32_768 else { throw Failure.promptTooLong }
        guard modelURL.isFileURL,
              let attributes = try? FileManager.default.attributesOfItem(atPath: modelURL.path),
              attributes[.type] as? FileAttributeType == .typeRegular,
              (attributes[.size] as? NSNumber)?.int64Value == 579_615_840 else {
            // A request queued before deletion must not reuse a mapped, deleted model.
            unload()
            throw Failure.load
        }
        if loadedURL != modelURL || context == nil {
            unload()
            if !backendInitialized {
                // Native diagnostics can contain paths or prompt fragments; keep our own timing-only log.
                llama_log_set(Self.nativeLogCallback(), nil)
                llama_backend_init()
                backendInitialized = true
            }
            let loadStarted = ContinuousClock.now
            defer { metrics.loadMS = LLMMetrics.milliseconds(since: loadStarted) }
            var parameters = llama_model_default_params()
#if targetEnvironment(simulator)
            parameters.n_gpu_layers = 0
#else
            parameters.n_gpu_layers = -1
#endif
            if control.pressure().count > 0 { throw Failure.memoryPressure }
            guard let loaded = llama_model_load_from_file(modelURL.path, parameters) else { throw Failure.load }
            model = loaded; loadedForAttempt = control.currentID
            metrics.memory.append(.capture("after_weights_load"))
            try checkBudget(deadline) // Cancellation during a non-interruptible load must not allocate a new context.
            // Do not start a new context allocation after observed pressure during loading.
            if control.pressure().count > 0 { throw Failure.memoryPressure }
            var configuration = llama_context_default_params()
            configuration.n_ctx = UInt32(LLMTokenBudget.context)
            configuration.n_batch = 64
            configuration.n_ubatch = 64
            configuration.n_seq_max = 1
            configuration.n_threads = 4
            configuration.n_threads_batch = 4
            guard let initialized = llama_init_from_model(loaded, configuration) else {
                unload()
                throw Failure.context
            }
            context = initialized
            loadedURL = modelURL
            logger.info("resident_mb=\(Self.residentMB().map(String.init) ?? "unavailable", privacy: .public) Model cold load: \(String(describing: loadStarted.duration(to: .now)), privacy: .public)")
        }
        loadedForAttempt = control.currentID
        metrics.memory.append(.capture("after_context_ready"))
        if metrics.coldStart == true, control.pressure().count > 0 { throw Failure.memoryPressure }
        metrics.residentMB = Self.residentMB()
        metrics.stage = .generation
        try checkBudget(deadline)
        guard let model, let context, let vocab = llama_model_get_vocab(model) else { throw Failure.context }
        // Reset BOTH recurrent gated-delta-net state and attention KV state for each request.
        llama_memory_clear(llama_get_memory(context), true)
        defer { llama_memory_clear(llama_get_memory(context), true) }

        // Qwen3.5's official text-only template with enable_thinking=false.
        // llama_chat_apply_template only renders ChatML, and omits the closed thinking prefix.
        let prompt = LLMTokenBudget.chatPrompt(system: system, user: user)
        func tokenCount(_ text: String, addSpecial: Bool) throws -> Int {
            let needed = llama_tokenize(vocab, text, Int32(text.utf8.count), nil, 0, addSpecial, true)
            guard needed <= 0, needed != Int32.min else { throw Failure.decode }
            return Int(-needed)
        }
        metrics.systemTokens = try tokenCount(system, addSpecial: false)
        if var envelope = try? JSONDecoder().decode([String: String].self, from: Data(user.utf8)) {
            envelope["text"] = ""
            let encoder = JSONEncoder(); encoder.outputFormatting = [.sortedKeys]
            let emptyUser = String(decoding: try encoder.encode(envelope), as: UTF8.self)
            let fixed = try tokenCount(LLMTokenBudget.chatPrompt(system: system, user: emptyUser), addSpecial: true)
            metrics.fixedPromptTokens = fixed; metrics.availableTextTokens = max(0, LLMTokenBudget.input - fixed)
        }
        let needed = llama_tokenize(vocab, prompt, Int32(prompt.utf8.count), nil, 0, true, true)
        if needed < 0, needed != Int32.min { metrics.inputTokens = Int(-needed) }
        guard needed < 0, needed != Int32.min else { throw Failure.decode }
        try LLMTokenBudget.validateInputCount(Int(-needed))
        var tokens = [llama_token](repeating: 0, count: Int(-needed))
        let count = llama_tokenize(vocab, prompt, Int32(prompt.utf8.count), &tokens, Int32(tokens.count), true, true)
        guard count > 0 else { throw Failure.decode }
        tokens = Array(tokens.prefix(Int(count)))
        metrics.inputTokens = tokens.count; metrics.outputTokens = 0
        guard let batch = llama_batch_ext_init(context) else { throw Failure.context }
        defer { llama_batch_ext_free(batch) }
        guard let sampler = llama_sampler_chain_init(llama_sampler_chain_default_params()) else { throw Failure.context }
        defer { llama_sampler_free(sampler) }
        guard let constraint = llama_sampler_init_grammar(vocab, grammar, "root") else { throw Failure.grammar }
        llama_sampler_chain_add(sampler, constraint)
        switch sampling {
        case .greedy: llama_sampler_chain_add(sampler, llama_sampler_init_greedy())
        case .temperature06:
            llama_sampler_chain_add(sampler, llama_sampler_init_temp(0.6))
            llama_sampler_chain_add(sampler, llama_sampler_init_dist(LLAMA_DEFAULT_SEED))
        }

        control.phase(.prefill)
        metrics.memory.append(.capture("before_prefill"))
        do {
            let prefillStart = ContinuousClock.now
            defer { metrics.prefillMS = LLMMetrics.milliseconds(since: prefillStart) }
            for start in stride(from: 0, to: tokens.count, by: 64) {
                try checkBudget(deadline)
                llama_batch_ext_clear(batch)
                for position in start..<min(start + 64, tokens.count) {
                    try add(tokens[position], position: position, logits: position == tokens.count - 1, to: batch)
                }
                metrics.nativeStatus = llama_process(context, LLAMA_PROCESS_TYPE_DECODE, batch)
                guard metrics.nativeStatus == 0 else { throw Failure.decode }
            }
        }
        metrics.memory.append(.capture("after_prefill"))
        if let resident = Self.residentMB() { metrics.residentMB = max(metrics.residentMB ?? resident, resident) }
        control.phase(.generation)
        let generationStart = ContinuousClock.now
        defer { metrics.generationMS = LLMMetrics.milliseconds(since: generationStart) }
        for index in 0..<LLMTokenBudget.output {
            if index % 64 == 0 { metrics.memory.append(.capture("generation_\(index)")) }
            try checkBudget(deadline)
            // sample also accepts the token into grammar state; do not accept it a second time.
            let token = llama_sampler_sample(sampler, context, -1)
            if index == 0 {
                metrics.firstTokenMS = LLMMetrics.milliseconds(since: started)
                logger.info("Inference first token: \(String(describing: started.duration(to: .now)), privacy: .public)")
            }
            if llama_vocab_is_eog(vocab, token) {
                metrics.termination = "eog"
                guard let text = String(bytes: output, encoding: .utf8) else { throw Failure.invalidUTF8 }
                return text
            }
            metrics.outputTokens = index + 1
            var piece = [CChar](repeating: 0, count: 256)
            var length = llama_token_to_piece(vocab, token, &piece, Int32(piece.count), 0, false)
            if length < 0 {
                guard length != Int32.min, -length <= 32_768 else { throw Failure.decode }
                piece = [CChar](repeating: 0, count: Int(-length))
                length = llama_token_to_piece(vocab, token, &piece, Int32(piece.count), 0, false)
            }
            guard length >= 0 else { throw Failure.decode }
            output.append(contentsOf: piece.prefix(Int(length)).map { UInt8(bitPattern: $0) })
            guard output.count <= 32_768 else { throw Failure.outputLimit }
            llama_batch_ext_clear(batch)
            try add(token, position: tokens.count + index, logits: true, to: batch)
            metrics.nativeStatus = llama_process(context, LLAMA_PROCESS_TYPE_DECODE, batch)
            guard metrics.nativeStatus == 0 else { throw Failure.decode }
        }
        metrics.termination = "output_limit"
        throw Failure.outputLimit
    }

    private func checkBudget(_ deadline: ContinuousClock.Instant) throws {
        try Task.checkCancellation()
#if os(iOS) && !targetEnvironment(simulator)
        // Zero is the public API's no-headroom indication, not a guessed MB threshold.
        if control.pressure().count > 0, os_proc_available_memory() == 0 { throw Failure.memoryPressure }
#endif
        guard ContinuousClock.now < deadline else { throw Failure.timeout }
    }

    private func add(_ token: llama_token, position: Int, logits: Bool, to batch: OpaquePointer) throws {
        let index = llama_batch_ext_add_token(batch, 0, token)
        var position = llama_pos(position)
        guard index >= 0,
              llama_batch_ext_set_pos(batch, index, &position),
              llama_batch_ext_set_output_logits(batch, index, logits) else { throw Failure.decode }
    }
}
