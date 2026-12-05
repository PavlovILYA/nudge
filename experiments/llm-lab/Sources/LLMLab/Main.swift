import Foundation
import CryptoKit

struct Options {
    var command = "test", mode = "fixture", suite = "regression", contract = "flat"
    var modelID: String?, artifacts = "standard", minimumFreeBytes: UInt64 = 0
    var caseID: String?, model: String?, output: String?, dataset: String?, fixtureOverlay: String?, fixtureCatalog: String?
    init(_ arguments: [String]) throws {
        var args = arguments
        if let first = args.first, !first.hasPrefix("--") { command = args.removeFirst() }
        while !args.isEmpty {
            let flag = args.removeFirst()
            if flag == "--help" { command = "help"; continue }
            guard !args.isEmpty else { throw LabError("Missing value for \(flag)") }
            let value = args.removeFirst()
            switch flag {
            case "--contract": contract = value
            case "--mode": mode = value
            case "--suite": suite = value
            case "--case": caseID = value
            case "--model": model = value
            case "--model-id": modelID = value
            case "--artifacts":
                guard ["standard","compact"].contains(value) else { throw LabError("Invalid artifacts mode") };artifacts = value
            case "--min-free-bytes":
                guard let n = UInt64(value) else { throw LabError("Invalid disk reserve") };minimumFreeBytes = n
            case "--output": output = value
            case "--dataset": dataset = value
            case "--fixtures": fixtureOverlay = value
            case "--catalog": fixtureCatalog = value
            default: throw LabError("Unknown option: \(flag)")
            }
        }
        _ = try labContract(contract)
        guard ["test","self-test","semantic-check","grammar-check","help","fast-path"].contains(command), ["fixture","native"].contains(mode), ["regression","smoke"].contains(suite) else { throw LabError("Invalid command/mode/suite. Use ./lab --help") }
    }
}
@main struct LLMLab {
    static func main() async {
        do {
            let options = try Options(Array(CommandLine.arguments.dropFirst()))
            if options.command == "help" {
                print("./lab self-test\n./lab test --mode fixture\n./lab test --mode native --suite smoke [--model PATH] [--output DIRECTORY]\n./lab test --mode native --case weekly_sunday_noon\n--contract flat|flat-opt|flat-semantic|typed|spans (default flat). --model-id qwen-0.8b-q4km|qwen-2b-q4km --artifacts standard|compact --min-free-bytes N.\n./lab compare --mode native --suite smoke\n./lab compare --saved PATH/results.jsonl (repeat per contract)\n--catalog PATH supplies an independent fixture catalog for an alternate dataset (native validates references only).\n--dataset PATH validates an alternate version-1 oracle dataset.\n./lab grammar-check --mode native (pinned engine, no GGUF)")
                return
            }
            guard let rootPath = ProcessInfo.processInfo.environment["LLM_LAB_ROOT"] else { throw LabError("Run through experiments/llm-lab/lab") }
            let root = URL(fileURLWithPath:rootPath)
            if options.command == "fast-path" { exit(try runFastPath(options,root:root)) }
            if options.command == "semantic-check" {
                try await runSemanticFlatTests(root:root)
                if options.mode == "native" { try validateGBNF(SemanticFlatContract().gbnf);print("PASS: semantic GBNF pinned parser") }
                return
            }
            if options.command == "grammar-check" { try await runGrammarChecks(root:root); return }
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
        let contract = try labContract(options.contract)
        let catalog = options.fixtureCatalog.map { URL(fileURLWithPath:$0) } ?? root.appendingPathComponent("Fixtures/\(options.contract == "flat-opt" ? "flat" : options.contract).json")
        var fixtures = try decoder.decode([String:Fixture].self,from:Data(contentsOf:catalog))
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
        let runtime = try decoder.decode(RuntimePin.self,from:Data(contentsOf:root.appendingPathComponent("runtime.lock.json")))
        let pin = try selectedPin(options.modelID,root:root,runtime:runtime)
        let model = options.model.map { URL(fileURLWithPath:$0) } ?? root.deletingLastPathComponent().deletingLastPathComponent().appendingPathComponent("build/llm-research/\(pin.modelFile)")
        if options.mode == "native" { try verifyModel(model,expectedSHA:pin.modelSHA256) }
        let runID = Date().ISO8601Format().replacingOccurrences(of:":",with:"-") + "-" + UUID().uuidString.prefix(8)
        let output = (options.output.map { URL(fileURLWithPath:$0) } ?? root.appendingPathComponent("Reports/runs")).appendingPathComponent(runID)
        try FileManager.default.createDirectory(at:output,withIntermediateDirectories:true)
        try Data(contentsOf:file).write(to:output.appendingPathComponent("dataset.json"))
        var buildInfo: [String:Any] = [:]
        if let manifest = ProcessInfo.processInfo.environment["LLM_LAB_BUILD_MANIFEST"] {
            let data = try Data(contentsOf:URL(fileURLWithPath:manifest))
            try data.write(to:output.appendingPathComponent("build-info.json"))
            buildInfo = (try JSONSerialization.jsonObject(with:data) as? [String:Any]) ?? [:]
        }
        let sourceCommit = buildInfo["sourceCommit"] as? String
        let sources = buildInfo["sources"] as? [String:String] ?? [:]
        let resolverHashes = sources.filter { $0.key.contains("Sources/Contracts/") || $0.key.hasPrefix("Nudge/") }
        let requests = output.appendingPathComponent("Requests")
        try FileManager.default.createDirectory(at:requests,withIntermediateDirectories:true)
        let jsonl = output.appendingPathComponent("results.jsonl")
        _ = FileManager.default.createFile(atPath:jsonl.path,contents:nil)
        let stream = try FileHandle(forWritingTo:jsonl); defer { try? stream.close() }
        let encoder = JSONEncoder(); encoder.outputFormatting = [.sortedKeys,.withoutEscapingSlashes]
        var results: [AttemptResult] = []
        print("Run \(runID) mode=\(options.mode) contract=\(contract.id) cases=\(cases.count) output=\(output.path)")
        for item in cases {
            let available = (try FileManager.default.attributesOfFileSystem(forPath:output.path)[.systemFreeSize] as? NSNumber)?.uint64Value ?? 0
            guard available >= options.minimumFreeBytes else { throw LabError("disk_reserve: stopping before next attempt") }
            let capture = DiagnosticCapture()
            let fixture = fixtures[item.fixture]!
            let native = options.mode == "native"
            let requestCapture = RequestCapture()
            guard item.id.range(of:"^[A-Za-z0-9_-]+$",options:.regularExpression) != nil else { throw LabError("Unsafe request artifact case ID") }
            let requestURL = options.artifacts == "compact" ? output.appendingPathComponent("requests.jsonl") : requests.appendingPathComponent(item.id + ".json")
            let interpreter = LocalLLMInterpreter(nativeRun:{system,user,grammar,id in
                try await requestCapture.record(system:system,user:user,grammar:grammar,url:requestURL,compact:options.artifacts == "compact",caseID:item.id)
                if native {
                    await requestCapture.started()
                    let generated = try await nativeGeneration(model:model,system:system,user:user,grammar:grammar,id:id)
                    await capture.generated(); return generated
                }
                return LLMGeneration(text:fixture.json)
            },publish:{await capture.record($0)},sampling:.greedy,trigger:"llm_lab_\(options.mode)")
            var trace = ContractTrace()
            var preparationMS: Double?
            var actual: DraftSnapshot?, failure: String?, code: String?, runtimeFailure = false
            let start = ContinuousClock.now
            do {
                let context = try item.context()
                let draft: ReminderDraft
                if options.contract == "flat" {
                    draft = try await interpreter.interpret(text:item.text,context:context)
                } else {
                    var report = LLMDiagnostic()
                    report.promptVersion = contract.promptVersion
                    report.captureSource(item.text)
                    let normalized = RuleBasedInterpreter.normalizedTranscript(item.text)
                    if normalized != item.text { report.normalizations.append("transcript_clock_spacing_normalized") }
                    var input = ["now":context.now.ISO8601Format(), "timeZone":context.timeZone.identifier, "locale":context.locale.identifier, "text":normalized]
                    if options.contract == "flat-semantic" {
                        let local = ISO8601DateFormatter();local.timeZone = context.timeZone
                        input["localNow"] = local.string(from:context.now)
                    }
                    let encoder = JSONEncoder(); encoder.outputFormatting = [.sortedKeys]
                    let user = String(decoding:try encoder.encode(input),as:UTF8.self)
                    let preparationStart = ContinuousClock.now
                    let grammar = try await contract.grammar(source:normalized,context:context)
                    preparationMS = contractMS(preparationStart)
                    try await requestCapture.record(system:contract.system,user:user,grammar:grammar,url:requestURL,compact:options.artifacts == "compact",caseID:item.id)
                    report.grammarProfile = contract.id
                    do {
                        let generated: LLMGeneration
                        if native {
                            await requestCapture.started()
                            generated = try await nativeGeneration(model:model,system:contract.system,user:user,grammar:grammar,id:report.id)
                            await capture.generated()
                        } else { generated = LLMGeneration(text:fixture.json) }
                        report.metrics = generated.metrics; report.captureJSON(generated.text)
                        trace.jsonValid = (try? JSONSerialization.jsonObject(with:Data(generated.text.utf8),options:.fragmentsAllowed)) != nil
                        draft = try await contract.interpret(json:generated.text,source:item.text,context:context,trace:&trace)
                        report.finish(.success)
                    } catch {
                        if let failure = error as? LLMGenerationFailure {
                            report.metrics = failure.metrics; report.captureJSON(failure.partialJSON)
                        }
                        report.stage = trace.stage == "decode" ? .jsonDecoding : .semanticValidation
                        report.errorCode = (error as? ContractError)?.code
                        report.finish(.failed)
                        report.decodeMS = trace.decodeMS; report.validationMS = trace.resolveMS
                        await capture.record(report)
                        throw error
                    }
                    report.stage = .success
                    report.decodeMS = trace.decodeMS; report.validationMS = trace.resolveMS
                    await capture.record(report)
                }
                _ = try draft.validated(now:context.now)
                guard draft.sourceText == item.text else { throw LabError("Production path lost original source") }
                actual = DraftSnapshot(draft)
            } catch {
                failure = (error as? LLMGenerationFailure).map { $0.code + ": " + $0.message } ?? String(describing:error)
                code = (error as? ContractError)?.code ?? (error as? LLMReminderIntent.IntentError)?.code ?? (error as? LLMGenerationFailure)?.code
                if let schema = schemaFailureCode(error,jsonValid:trace.jsonValid) { code = schema }
                runtimeFailure = error is LLMGenerationFailure || (schemaFailureCode(error,jsonValid:trace.jsonValid) == nil && !(error is ContractError) && !(error is DecodingError) && !(error is LLMReminderIntent.IntentError) && !(error is ReminderDraft.ValidationError) && !(error is Reminder.ValidationError) && !(error is RecurrenceRule.RuleError))
                if code == nil { code = runtimeFailure ? "runtime_failure" : "draft_validation_failed" }
            }
            let request = await requestCapture.last
            let diagnostic = await capture.last
            let completed = await capture.nativeCompleted
            // No native run may pass with a draft produced without a completed GGUF call.
            if native, !completed { actual = nil; code = code ?? "native_not_executed"; runtimeFailure = true }
            let evaluation = evaluate(expected:item.expected,actual:actual,errorCode:code,runtimeFailure:runtimeFailure,normalizations:diagnostic?.normalizations ?? [],normalizedText:RuleBasedInterpreter.normalizedTranscript(item.text))
            var row = AttemptResult(runID:runID,testID:item.id,category:item.category,mode:options.mode,source:item.text,normalizedText:RuleBasedInterpreter.normalizedTranscript(item.text),expected:item.expected,rawJSON:diagnostic?.json,rawFields:parsedRawFields(diagnostic?.json),actual:actual,error:failure ?? code,diagnostic:diagnostic,modelSHA256:pin.modelSHA256,runtimeCommit:pin.commit,modelRevision:pin.modelRevision,promptVersion:contract.promptVersion,contract:contract.id,nativeInferenceCompleted:completed,modelVerified:native,fixtureProvenance:native ? nil : fixture.provenance,classification:evaluation.classification,differences:evaluation.differences,wallMS:LLMMetrics.milliseconds(since:start),trace:options.contract == "flat" ? nil : trace,errorCode:code,errorCategories:failureCategories(evaluation,expected:item.expected.draft,actual:actual,code:code,context:try item.context()))
            row.nativeCallStarted = await requestCapture.nativeStarted
            row.preparationMS = preparationMS
            row.promptBytes = request?.system.utf8.count
            row.grammarBytes = request?.grammar.utf8.count
            row.provenance = AttemptProvenance(sourceCommit:sourceCommit,promptVersion:contract.promptVersion,promptHash:request.map { sha256($0.system) },grammarVersion:contract.id + "-gbnf",grammarHash:request.map { sha256($0.grammar) },resolverSourceHashes:resolverHashes)
            row.failureStage = failure == nil ? nil : (runtimeFailure ? "runtime" : options.contract == "flat" ? diagnostic?.stage.rawValue : trace.stage)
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
