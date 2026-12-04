import Foundation

struct FastPathAttempt: Encodable {
    let runID: String
    let testID: String
    let category: String
    let source: String
    let normalizedText: String
    let expected: ExpectedResult
    let contract: String
    let mode = "deterministic"
    let route: String
    let classification: String
    let actual: DraftSnapshot?
    let errorCode: String?
    let reason: String?
    let differences: [String]
    let errorCategories: [String]
    let decisionMS: Double
    let wallMS: Double
    let memory: [LLMMemorySample]
    let nativeCallStarted = false
    let nativeInferenceCompleted = false
    let modelUsed = false
    let inputTokens = 0
    let outputTokens = 0
}

func runFastPath(_ options: Options, root: URL) throws -> Int32 {
    guard options.mode == "fixture", let datasetPath=options.dataset, let catalogPath=options.fixtureCatalog else {
        throw LabError("fast-path requires --dataset/--catalog and the model-free fixture build")
    }
    let decoder=JSONDecoder(), fast=DeterministicFastPath()
    let data=try Data(contentsOf:URL(fileURLWithPath:datasetPath))
    let dataset=try decoder.decode(Dataset.self,from:data)
    let catalog=try decoder.decode([String:Fixture].self,from:Data(contentsOf:URL(fileURLWithPath:catalogPath)))
    try dataset.validate(fixtures:catalog) // ID registration only; JSON responses never read.
    let runID=Date().ISO8601Format().replacingOccurrences(of:":",with:"-") + "-" + UUID().uuidString.prefix(8)
    let parent=options.output.map { URL(fileURLWithPath:$0) } ?? root.appendingPathComponent("Reports/runs")
    let output=parent.appendingPathComponent(runID)
    try FileManager.default.createDirectory(at:output,withIntermediateDirectories:true)
    try data.write(to:output.appendingPathComponent("dataset.json"))
    if let manifest=ProcessInfo.processInfo.environment["LLM_LAB_BUILD_MANIFEST"] {
        try Data(contentsOf:URL(fileURLWithPath:manifest)).write(to:output.appendingPathComponent("build-info.json"))
    }
    let file=output.appendingPathComponent("results.jsonl")
    _ = FileManager.default.createFile(atPath:file.path,contents:nil)
    let stream=try FileHandle(forWritingTo:file);defer { try? stream.close() }
    let encoder=JSONEncoder();encoder.outputFormatting=[.sortedKeys,.withoutEscapingSlashes]
    var outcomes: [String:Int]=[:], routes: [String:Int]=[:], bad=0
    for item in dataset.cases {
        let start=ContinuousClock.now, before=LLMMemorySample.capture("before_fast_path")
        let context=try item.context(), decisionStart=ContinuousClock.now
        var actual: DraftSnapshot?, code: String?, reason: String?, route="", evaluation: Evaluation?
        let normalized=RuleBasedInterpreter.normalizedTranscript(item.text)
        do {
            switch try fast.interpret(source:item.text,context:context) {
            case .draft(let draft):actual=DraftSnapshot(draft);route="draft"
            case .rejected(let error):code=error.code;reason=error.detail;route="rejected"
            case .needsLLM(let why):reason=why;route="needsLLM"
            }
        } catch { code="fast_path_failure";reason=String(describing:error);route="technical_failure" }
        let decisionMS=contractMS(decisionStart)
        if route != "needsLLM" {
            evaluation=evaluate(expected:item.expected,actual:actual,errorCode:code,runtimeFailure:route=="technical_failure",normalizations:normalized==item.text ? [] : ["transcript_clock_spacing_normalized"],normalizedText:normalized)
        }
        let classification=evaluation?.classification.rawValue ?? "NEEDS_LLM"
        let categories=evaluation.map { failureCategories($0,expected:item.expected.draft,actual:actual,code:code,context:context) } ?? []
        let row=FastPathAttempt(runID:runID,testID:item.id,category:item.category,source:item.text,normalizedText:normalized,expected:item.expected,contract:fast.id,route:route,classification:classification,actual:actual,errorCode:code,reason:reason,differences:evaluation?.differences ?? [],errorCategories:categories,decisionMS:decisionMS,wallMS:contractMS(start),memory:[before,.capture("after_fast_path")])
        try stream.write(contentsOf:encoder.encode(row));try stream.write(contentsOf:Data([10]));try stream.synchronize()
        outcomes[classification,default:0] += 1;routes[route,default:0] += 1
        if let evaluation, !evaluation.classification.correct { bad += 1 }
        print("[\(classification)] \(item.id) route=\(route)");fflush(stdout)
    }
    let report: [String:Any]=["runID":runID,"contract":fast.id,"cases":dataset.cases.count,"routes":routes,"classifications":outcomes,"llmCalls":0,"needsLLMIsRoutingNotFailure":true]
    try JSONSerialization.data(withJSONObject:report,options:[.prettyPrinted,.sortedKeys]).write(to:output.appendingPathComponent("report.json"))
    print("Fast path complete: \(output.path)")
    return bad==0 ? 0 : 1
}
