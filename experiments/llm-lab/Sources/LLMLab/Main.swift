import Foundation

struct Options {
    var command = "test", mode = "fixture", suite = "regression"
    var caseID: String?, model: String?, output: String?, dataset: String?, fixtureOverlay: String?
    init(_ arguments: [String]) throws {
        var args = arguments
        if let first = args.first, !first.hasPrefix("--") { command = args.removeFirst() }
        while !args.isEmpty {
            let flag = args.removeFirst()
            if flag == "--help" { command = "help"; continue }
            guard !args.isEmpty else { throw LabError("Missing value for \(flag)") }
            let value = args.removeFirst()
            switch flag {
            case "--mode": mode = value
            case "--suite": suite = value
            case "--case": caseID = value
            case "--model": model = value
            case "--output": output = value
            case "--dataset": dataset = value
            case "--fixtures": fixtureOverlay = value
            default: throw LabError("Unknown option: \(flag)")
            }
        }
        guard ["test","self-test","help"].contains(command), ["fixture","native"].contains(mode), ["regression","smoke"].contains(suite) else { throw LabError("Invalid command/mode/suite. Use ./lab --help") }
    }
}
@main struct LLMLab {
    static func main() async {
        do {
            let options = try Options(Array(CommandLine.arguments.dropFirst()))
            if options.command == "help" {
                print("./lab self-test\n./lab test --mode fixture\n./lab test --mode native --suite smoke [--model PATH] [--output DIRECTORY]\n./lab test --mode native --case weekly_sunday_noon\n--dataset PATH validates an alternate version-1 flat-contract dataset.")
                return
            }
            guard let rootPath = ProcessInfo.processInfo.environment["LLM_LAB_ROOT"] else { throw LabError("Run through experiments/llm-lab/lab") }
            let root = URL(fileURLWithPath:rootPath)
            if options.command == "self-test" { try await runSelfTests(root:root); print("PASS: lab self-tests"); return }
            let status = try await execute(options,root:root)
            await unloadNative()
            exit(status)
        } catch {
            await unloadNative()
            FileHandle.standardError.write(Data("LLM Lab: \(error.localizedDescription)\n".utf8))
            exit(2)
        }
    }
    static func execute(_ options: Options, root: URL) async throws -> Int32 {
        let decoder = JSONDecoder()
        var fixtures = try decoder.decode([String:Fixture].self,from:Data(contentsOf:root.appendingPathComponent("Fixtures/flat.json")))
        if let overlay = options.fixtureOverlay {
            guard options.mode == "fixture" else { throw LabError("--fixtures is only allowed in fixture mode; native never substitutes fixture JSON for generation") }
            let overrides = try decoder.decode([String:Fixture].self,from:Data(contentsOf:URL(fileURLWithPath:overlay)))
            fixtures.merge(overrides) { _, override in override }
        }
        let file = options.dataset.map { URL(fileURLWithPath:$0) } ?? root.appendingPathComponent("Datasets/regression.json")
        let dataset = try decoder.decode(Dataset.self,from:Data(contentsOf:file))
        try dataset.validate(fixtures:fixtures) // Validate the entire dataset before selecting cases or running a model.
        var cases = dataset.cases
        if options.suite == "smoke" {
            let smoke = try decoder.decode(SmokeSuite.self,from:Data(contentsOf:root.appendingPathComponent("Datasets/smoke.json")))
            guard smoke.schemaVersion == 1, !smoke.caseIDs.isEmpty, Set(smoke.caseIDs).count == smoke.caseIDs.count,
                  Set(smoke.caseIDs).isSubset(of:Set(cases.map(\.id))) else { throw LabError("Invalid smoke suite IDs") }
            cases = smoke.caseIDs.compactMap { id in cases.first { $0.id == id } }
        }
        if let id = options.caseID {
            guard let item = cases.first(where: { $0.id == id }) else { throw LabError("Case not found in selected suite: \(id)") }
            cases = [item]
        }
        let pin = try decoder.decode(RuntimePin.self,from:Data(contentsOf:root.appendingPathComponent("runtime.lock.json")))
        let model = options.model.map { URL(fileURLWithPath:$0) } ?? root.deletingLastPathComponent().deletingLastPathComponent().appendingPathComponent("build/llm-research/\(pin.modelFile)")
        if options.mode == "native" { try verifyModel(model,expectedSHA:pin.modelSHA256) }
        let runID = Date().ISO8601Format().replacingOccurrences(of:":",with:"-") + "-" + UUID().uuidString.prefix(8)
        let output = (options.output.map { URL(fileURLWithPath:$0) } ?? root.appendingPathComponent("Reports/runs")).appendingPathComponent(runID)
        try FileManager.default.createDirectory(at:output,withIntermediateDirectories:true)
        try Data(contentsOf:file).write(to:output.appendingPathComponent("dataset.json"))
        if let manifest = ProcessInfo.processInfo.environment["LLM_LAB_BUILD_MANIFEST"] {
            try Data(contentsOf:URL(fileURLWithPath:manifest)).write(to:output.appendingPathComponent("build-info.json"))
        }
        let jsonl = output.appendingPathComponent("results.jsonl")
        _ = FileManager.default.createFile(atPath:jsonl.path,contents:nil)
        let stream = try FileHandle(forWritingTo:jsonl); defer { try? stream.close() }
        let encoder = JSONEncoder(); encoder.outputFormatting = [.sortedKeys,.withoutEscapingSlashes]
        var results: [AttemptResult] = []
        print("Run \(runID) mode=\(options.mode) cases=\(cases.count) output=\(output.path)")
        for item in cases {
            let capture = DiagnosticCapture()
            let fixture = fixtures[item.fixture]!
            let native = options.mode == "native"
            let interpreter = LocalLLMInterpreter(nativeRun:{system,user,grammar,id in
                if native {
                    let generated = try await nativeGeneration(model:model,system:system,user:user,grammar:grammar,id:id)
                    await capture.generated(); return generated
                }
                return LLMGeneration(text:fixture.json)
            },publish:{await capture.record($0)},sampling:.greedy,trigger:"llm_lab_\(options.mode)")
            var actual: DraftSnapshot?, failure: String?, code: String?, runtimeFailure = false
            let start = ContinuousClock.now
            do {
                let context = try item.context()
                let draft = try await interpreter.interpret(text:item.text,context:context)
                _ = try draft.validated(now:context.now)
                guard draft.sourceText == item.text else { throw LabError("Production path lost original source") }
                actual = DraftSnapshot(draft)
            } catch {
                failure = (error as? LLMGenerationFailure).map { $0.code + ": " + $0.message } ?? String(describing:error)
                code = (error as? LLMReminderIntent.IntentError)?.code ?? (error as? LLMGenerationFailure)?.code
                runtimeFailure = error is LLMGenerationFailure || (!(error is LLMReminderIntent.IntentError) && !(error is ReminderDraft.ValidationError) && !(error is Reminder.ValidationError) && !(error is RecurrenceRule.RuleError))
                if code == nil { code = runtimeFailure ? "runtime_failure" : "draft_validation_failed" }
            }
            let diagnostic = await capture.last
            let completed = await capture.nativeCompleted
            // No native run may pass with a draft produced without a completed GGUF call.
            if native, !completed { actual = nil; code = code ?? "native_not_executed"; runtimeFailure = true }
            let evaluation = evaluate(expected:item.expected,actual:actual,errorCode:code,runtimeFailure:runtimeFailure,normalizations:diagnostic?.normalizations ?? [],normalizedText:RuleBasedInterpreter.normalizedTranscript(item.text))
            let row = AttemptResult(runID:runID,testID:item.id,category:item.category,mode:options.mode,source:item.text,normalizedText:RuleBasedInterpreter.normalizedTranscript(item.text),expected:item.expected,rawJSON:diagnostic?.json,rawFields:parsedRawFields(diagnostic?.json),actual:actual,error:failure ?? code,diagnostic:diagnostic,modelSHA256:pin.modelSHA256,runtimeCommit:pin.commit,modelRevision:pin.modelRevision,promptVersion:LocalLLMInterpreter.promptVersion,nativeInferenceCompleted:completed,modelVerified:native,fixtureProvenance:native ? nil : fixture.provenance,classification:evaluation.classification,differences:evaluation.differences,wallMS:LLMMetrics.milliseconds(since:start))
            results.append(row)
            try stream.write(contentsOf:encoder.encode(row)); try stream.write(contentsOf:Data([10])); try stream.synchronize()
            print("[\(row.classification.rawValue)] \(item.id)\(row.differences.isEmpty ? "" : " — " + row.differences.joined(separator:"; "))")
            fflush(stdout)
        }
        let report = renderReport(results,runID:runID)
        try report.write(to:output.appendingPathComponent("report.md"),atomically:true,encoding:.utf8)
        print("\n" + report.components(separatedBy:"## Categories")[0]); print("Report: \(output.path)/report.md")
        return results.allSatisfy { $0.classification.correct } ? 0 : 1
    }
}
