import Foundation

func runSelfTests(root: URL) async throws {
    try await runSemanticFlatTests(root:root)
    try runDeterministicFastPathTests(root:root)
    try await runGenerationTests(root: root)
    try await runContractTests(root: root)
    try await runAdditionalContractTests(root: root)
    try await runOmissionReviewTests(root: root)
    try runJSONClassificationTests()
    func check(_ condition: Bool, _ message: String) throws { if !condition { throw LabError("Self-test failed: \(message)") } }
    func snapshot(_ patch: [String:Any] = [:]) throws -> DraftSnapshot {
        var value: [String:Any] = ["title":"Позвонить маме","date":"2026-12-02T07:00:00Z","precision":"time","alarm":true,"calendar":true]
        patch.forEach { value[$0.key] = $0.value }
        return try JSONDecoder().decode(DraftSnapshot.self,from:JSONSerialization.data(withJSONObject:value))
    }
    let target = try snapshot()
    let expected = ExpectedResult(outcome:"draft",draft:target,errorCodes:nil,requiredNormalizations:nil)
    let rejection = ExpectedResult(outcome:"rejection",draft:nil,errorCodes:["date_invalid"],requiredNormalizations:nil)
    func result(_ actual: DraftSnapshot?, _ error: String? = nil, runtime: Bool = false, oracle: ExpectedResult? = nil) -> Evaluation {
        evaluate(expected:oracle ?? expected,actual:actual,errorCode:error,runtimeFailure:runtime,normalizations:[])
    }
    try check(result(target).classification == .pass,"exact draft")
    try check(result(try snapshot(["date":"2026-12-03T07:00:00Z"])).classification == .wrongAcceptance,"wrong date must fail")
    try check(result(try snapshot(["alarm":false])).classification == .wrongAcceptance,"wrong alarm must fail")
    try check(result(try snapshot(["date":NSNull(),"precision":"none"])).classification == .wrongAcceptance,"omitted explicit time must fail")
    try check(result(nil,"source_temporal_omitted").classification == .falseRejection,"valid command rejected")
    try check(result(nil,"date_invalid",oracle:rejection).classification == .safeRejection,"invalid date safely rejected")
    try check(result(nil,"json_invalid",oracle:rejection).classification == .falseRejection,"unrelated rejection must not pass")
    try check(result(target,oracle:rejection).classification == .unexpectedSuccess,"unsafe success")
    try check(result(nil,"runtime_load",runtime:true,oracle:rejection).classification == .runtimeFailure,"missing native runtime must never be safe rejection")
    try check(percentile([1,2,3,4,5],0.5) == 3 && percentile([1,2,3,4,5],0.95) == 5,"nearest-rank latency")
    try check(median([1,2,3,4]) == 2.5 && median([]) == nil,"conventional median")
    let dataset = try JSONDecoder().decode(Dataset.self,from:Data(contentsOf:root.appendingPathComponent("Datasets/regression.json")))
    let fixtures = try JSONDecoder().decode([String:Fixture].self,from:Data(contentsOf:root.appendingPathComponent("Fixtures/flat.json")))
    try dataset.validate(fixtures:fixtures)
    // Existing 51-case suite covers explicit_calendar_on, alarm-off and the multi-weekday sports action.
    // These additional boundary checks protect conjunctions, literal task words and quoted text.
    let actionContext = try dataset.cases[0].context()
    let actionCases = [
        ("Напомни завтра в 12:00 позвонить маме и добавь в календарь", "Позвонить маме", 12, #""calendar":true"#),
        ("Завтра в 10 утра купить хлеб и включи будильник", "Купить хлеб", 10, #""alarm":true"#),
        ("Завтра в 10 утра купить хлеб и не добавляй в календарь", "Купить хлеб", 10, #""calendar":false"#),
        ("Завтра в 10 утра обновить календарь", "Обновить календарь", 10, ""),
        ("Завтра в 10 утра купить будильник", "Купить будильник", 10, ""),
        ("Завтра в 10 утра добавить встречу в календарь", "Добавить встречу в календарь", 10, ""),
        ("Завтра в 10 утра записать фразу «добавь в календарь»", "Записать фразу «добавь в календарь»", 10, ""),
        ("Завтра в 10 утра записать фразу «не добавляй в календарь»", "Записать фразу «не добавляй в календарь»", 10, ""),
        ("Завтра в 10 утра купить будильник без сигнала", "Купить будильник без сигнала", 10, ""),
        ("Завтра в 10 утра купить будильник, без сигнала", "Купить будильник, без сигнала", 10, "")
    ]
    for (source,title,hour,preference) in actionCases {
        let titleJSON = String(decoding:try JSONEncoder().encode(title),as:UTF8.self)
        let json = "{\"title\":\(titleJSON),\"dayOffset\":1,\"hour\":\(hour)" + (preference.isEmpty ? "" : "," + preference) + "}"
        let interpreter = LocalLLMInterpreter { _,_,_ in json }
        let draft = try await interpreter.interpret(text:source,context:actionContext)
        try check(draft.title == title,"service clause changed the task action: " + source)
        try check(draft.sourceText == source,"original transcript changed")
        let evidence = try await LLMReminderIntent.sourceEvidence(source,context:actionContext)
        // The existing rule parser trims terminal punctuation (including a closing quote)
        // from evidence. The final draft above must still preserve the exact quoted title.
        try check(evidence.title == title.trimmingCharacters(in:.punctuationCharacters),"source evidence deleted literal text or retained a service clause: " + source)
        if preference.contains("calendar") { try check(draft.calendarEnabled == !preference.contains("false"),"Calendar preference changed") }
        if preference.contains("alarm") { try check(draft.alarmEnabled,"explicit alarm-on lost") }
    }
    let duplicate = Dataset(schemaVersion:1,contract:dataset.contract,cases:[dataset.cases[0],dataset.cases[0]])
    do { try duplicate.validate(fixtures:fixtures); throw LabError("Self-test failed: duplicate dataset accepted") }
    catch let error as LabError { if error.message.hasPrefix("Self-test failed:") { throw error } }
    let invalid = Dataset(schemaVersion:99,contract:dataset.contract,cases:dataset.cases)
    do { try invalid.validate(fixtures:fixtures); throw LabError("Self-test failed: invalid dataset schema accepted") }
    catch let error as LabError { if error.message.hasPrefix("Self-test failed:") { throw error } }
    do { try verifyModel(root.appendingPathComponent("missing-model.gguf"),expectedSHA:""); throw LabError("Self-test failed: missing model accepted") }
    catch let error as LabError { if error.message.hasPrefix("Self-test failed:") { throw error } }
    let corrupt = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString + ".gguf")
    try Data("not a GGUF".utf8).write(to:corrupt)
    defer { try? FileManager.default.removeItem(at:corrupt) }
    do { try verifyModel(corrupt,expectedSHA:""); throw LabError("Self-test failed: corrupt model accepted") }
    catch let error as LabError { if error.message.hasPrefix("Self-test failed:") { throw error } }
    let reported = try JSONDecoder().decode([String:Fixture].self,from:Data(contentsOf:root.appendingPathComponent("Fixtures/reported.json")))
    for (id, fixture) in reported {
        let item = dataset.cases.first { $0.id == id }!
        let capture = DiagnosticCapture()
        let interpreter = LocalLLMInterpreter(run:{_,_,_ in LLMGeneration(text:fixture.json)},publish:{await capture.record($0)})
        var actual: DraftSnapshot?, code: String?
        do { actual = DraftSnapshot(try await interpreter.interpret(text:item.text,context:item.context())) }
        catch { code = (error as? LLMReminderIntent.IntentError)?.code }
        let report = await capture.last
        let evaluation = evaluate(expected:item.expected,actual:actual,errorCode:code,runtimeFailure:false,normalizations:report?.normalizations ?? [],normalizedText:RuleBasedInterpreter.normalizedTranscript(item.text))
        try check(evaluation.classification == .falseRejection,"reported bad output must fail its unchanged valid-command oracle: " + id)
        try check(report?.json == fixture.json,"raw rejected JSON must be preserved: " + id)
    }
    var normalizedOracle = expected
    normalizedOracle.normalizedText = "в 12:00"
    let badNormalization = evaluate(expected:normalizedOracle,actual:target,errorCode:nil,runtimeFailure:false,normalizations:[],normalizedText:"в 12: 0 0")
    try check(badNormalization.classification == .wrongAcceptance,"normalization output must match its independent oracle")
    let fixtureOnly = renderReport([],runID:"self-test")
    try check(fixtureOnly.contains("unavailable"),"fixture timings must not pretend to be native")
}
