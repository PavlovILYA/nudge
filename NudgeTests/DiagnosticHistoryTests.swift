import Foundation
import XCTest
@testable import Nudge

final class DiagnosticHistoryTests: XCTestCase {
    private let now = Date(timeIntervalSince1970: 1_900_000_000)
    private func directory() -> URL { FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString) }
    private func report(at date: Date, status: LLMDiagnostic.Status = .success) -> LLMDiagnostic {
        var report = LLMDiagnostic(startedOn: date)
        report.captureSource("PRIVATE source"); report.captureJSON(#"{"title":"PRIVATE task"}"#)
        report.reason = "PRIVATE model issue"; report.errorCode = "json_schema"
        report.normalizations = ["PRIVATE unexpected model detail"]
        report.revision = 1
        if status != .running { report.finish(status) }
        return report
    }
    func testHistorySurvivesRestartAndRedactsPrivateData() async throws {
        let url = directory(); defer { try? FileManager.default.removeItem(at: url) }
        let first = LLMDiagnosticHistory(directory: url, sessionID: UUID())
        let success = report(at: now)
        let running = report(at: now.addingTimeInterval(-1), status: .running)
        try await first.upsert(success, now: now); try await first.upsert(running, now: now)
        let raw = try String(contentsOf: url.appendingPathComponent("attempts.jsonl"), encoding: .utf8)
        XCTAssertFalse(raw.contains("PRIVATE"))
        let second = LLMDiagnosticHistory(directory: url, sessionID: UUID())
        let summaries = try await second.summaries(now: now)
        XCTAssertEqual(summaries.count, 2)
        let saved = try await second.detail(success.id, now: now)
        XCTAssertEqual(saved?.id, success.id); XCTAssertEqual(saved?.status, .success); XCTAssertNil(saved?.json)
        let interrupted = try await second.detail(running.id, now: now)
        XCTAssertEqual(interrupted?.status, .cancelled); XCTAssertEqual(interrupted?.errorCode, "process_interrupted")
        XCTAssertTrue(try url.resourceValues(forKeys: [.isExcludedFromBackupKey]).isExcludedFromBackup == true)
    }
    func testRetentionIs24HoursAnd100UniqueAttempts() async throws {
        let url = directory(); defer { try? FileManager.default.removeItem(at: url) }
        let history = LLMDiagnosticHistory(directory: url)
        try await history.upsert(report(at: now.addingTimeInterval(-86401)), now: now)
        for index in 0..<105 { try await history.upsert(report(at: now.addingTimeInterval(-Double(index))), now: now) }
        let summaries = try await history.summaries(now: now)
        XCTAssertEqual(summaries.count, 100)
        XCTAssertEqual(summaries.first?.startedOn, now)
        let expired = try await history.summaries(now: now.addingTimeInterval(86401))
        XCTAssertTrue(expired.isEmpty)
    }
    func testOptInDetailsScrubbingExportAndClear() async throws {
        let url = directory(); defer { try? FileManager.default.removeItem(at: url) }
        let history = LLMDiagnosticHistory(directory: url)
        try await history.setDetailed(true, now: now)
        let value = report(at: now)
        try await history.upsert(value, now: now)
        let detail = try await history.detail(value.id, now: now)
        XCTAssertEqual(detail?.json, value.json); XCTAssertEqual(detail?.sourceText, value.sourceText)
        let exported = try await history.export(now: now)
        XCTAssertTrue(try String(contentsOf: exported, encoding: .utf8).contains("PRIVATE"))
        try await history.setDetailed(false, now: now)
        XCTAssertFalse(FileManager.default.fileExists(atPath: exported.path))
        try await history.upsert(value, now: now) // A late full payload cannot undo revocation.
        XCTAssertFalse(try String(contentsOf: url.appendingPathComponent("attempts.jsonl"), encoding: .utf8).contains("PRIVATE"))
        try await history.clear(now: now.addingTimeInterval(1))
        try await history.upsert(value, now: now.addingTimeInterval(1))
        let empty = try await history.summaries(now: now.addingTimeInterval(1))
        XCTAssertTrue(empty.isEmpty)
        let newAttempt = report(at: now.addingTimeInterval(2))
        try await history.upsert(newAttempt, now: now.addingTimeInterval(2))
        let afterClear = try await history.summaries(now: now.addingTimeInterval(2))
        XCTAssertEqual(afterClear.map(\.id), [newAttempt.id])
    }
    func testStagesReplaceOneRowAndOlderUpdatesCannotResurrectIt() async throws {
        let url = directory(); defer { try? FileManager.default.removeItem(at: url) }
        let history = LLMDiagnosticHistory(directory: url)
        var running = report(at: now, status: .running); running.captureJSON(nil)
        try await history.upsert(running, now: now)
        var failed = running; failed.revision = 2; failed.errorCode = "runtime_context"; failed.finish(.failed)
        try await history.upsert(failed, now: now)
        try await history.upsert(running, now: now)
        let rows = try await history.summaries(now: now)
        XCTAssertEqual(rows.count, 1); XCTAssertEqual(rows.first?.status, .failed)
        let detail = try await history.detail(running.id, now: now)
        XCTAssertNil(detail?.json); XCTAssertEqual(detail?.errorCode, "runtime_context")
    }
    func testWarningIsDurableAndDoesNotConvertSuccessToCancellation() async throws {
        let url = directory(); defer { try? FileManager.default.removeItem(at: url) }
        let history = LLMDiagnosticHistory(directory: url)
        var value = report(at: now, status: .running); value.errorCode = nil; value.reason = nil
        try await history.upsert(value, now: now)
        let warning = LLMMemorySample(at: now, phase: "warning_generation", rssBytes: 700_000_000, footprintBytes: 650_000_000, availableBytes: 200_000_000)
        try await history.appendWarning(warning, to: value.id, now: now)
        value.revision = 2; value.finish(.success)
        try await history.upsert(value, now: now)
        let saved = try await history.detail(value.id, now: now)
        XCTAssertEqual(saved?.status, .success); XCTAssertEqual(saved?.metrics.memoryWarningCount, 1)
        XCTAssertEqual(saved?.metrics.warnings.first?.phase, "warning_generation")
    }

    func testOversizedDetailedRecordsFallBackToTechnicalMetadata() async throws {
        let url = directory(); defer { try? FileManager.default.removeItem(at: url) }
        let history = LLMDiagnosticHistory(directory: url, detailed: true)
        var value = report(at: now)
        value.captureSource(String(repeating: "\u{0001}", count: 32768))
        value.captureJSON(String(repeating: "\u{0001}", count: 32768))
        try await history.upsert(value, now: now)
        let saved = try await history.detail(value.id, now: now)
        XCTAssertNil(saved?.json); XCTAssertNil(saved?.sourceText)
        XCTAssertEqual(saved?.reason, "private_payload_omitted_size_limit")
    }

    func test605OldHistoryWithoutGrammarProfileStillLoads() async throws {
        let url = directory(); defer { try? FileManager.default.removeItem(at: url) }
        let history = LLMDiagnosticHistory(directory: url)
        var entry = report(at: now); entry.appVersion = "0.6.0.4"; entry.promptVersion = "derived-time-v3-final"
        entry.grammarProfile = "undated"
        try await history.upsert(entry, now: now)
        let file = url.appendingPathComponent("attempts.jsonl")
        var object = try JSONSerialization.jsonObject(with: Data(contentsOf:file)) as! [String:Any]
        object.removeValue(forKey:"grammarProfile")
        var data = try JSONSerialization.data(withJSONObject:object); data.append(10)
        try data.write(to:file)
        let restored = try await LLMDiagnosticHistory(directory:url).detail(entry.id,now:now)
        XCTAssertEqual(restored?.appVersion,"0.6.0.4"); XCTAssertEqual(restored?.promptVersion,"derived-time-v3-final")
        XCTAssertNil(restored?.grammarProfile)
    }

    func testMemoryWarningIsObservationAndNativeOwnershipIsExclusive() {
        let control = LLMRuntimeControl()
        let first = UUID(), second = UUID()
        XCTAssertTrue(control.begin(first)); XCTAssertFalse(control.begin(second))
        control.phase(.generation)
        let warning = control.warning()
        XCTAssertEqual(warning?.0, first); XCTAssertEqual(warning?.1.phase, "warning_generation")
        XCTAssertEqual(control.currentPhase, .generation); XCTAssertEqual(control.pressure().count, 1)
        control.phase(.releasing); control.finish()
        XCTAssertTrue(control.begin(second)); XCTAssertEqual(control.pressure().count, 0)
        control.finish()
    }
    func testQueuedAttemptKeepsItsIDAndCancellationBeforeJSON() async throws {
        let capture = AttemptCapture()
        let attempt = LLMDiagnostic()
        await capture.save(attempt) // The UI's synchronous request registration.
        let interpreter = LocalLLMInterpreter(nativeRun: { _, _, _, id in
            XCTAssertEqual(id, attempt.id)
            return LLMGeneration(text: #"{"title":"Купить хлеб"}"#)
        }, publish: { await capture.save($0) }, sampling: .greedy, trigger: "explicit_reanalysis", attempt: attempt)
        _ = try await interpreter.interpret(text: "Купить хлеб", context: InterpretationContext(now: now, calendar: .current, timeZone: .current, locale: Locale(identifier: "ru_RU")))
        let reports = await capture.reports
        XCTAssertEqual(Set(reports.map(\.id)), [attempt.id]); XCTAssertEqual(reports.last?.status, .success)
        let cancelledAttempt = LLMDiagnostic()
        let context = InterpretationContext(now: now, calendar: .current, timeZone: .current, locale: Locale(identifier: "ru_RU"))
        let cancelledInterpreter = LocalLLMInterpreter(nativeRun: { _, _, _, _ in
            XCTFail("Cancelled work entered generation"); return LLMGeneration(text: "{}")
        }, publish: { await capture.save($0) }, sampling: .greedy, trigger: "explicit_reanalysis", attempt: cancelledAttempt)
        let operation = Task { () async throws -> ReminderDraft in
            withUnsafeCurrentTask { $0?.cancel() }
            return try await cancelledInterpreter.interpret(text: "Купить хлеб", context: context)
        }
        do { _ = try await operation.value; XCTFail("Cancellation ignored") } catch { }
        let final = await capture.reports.last
        XCTAssertEqual(final?.id, cancelledAttempt.id); XCTAssertEqual(final?.status, .cancelled); XCTAssertNil(final?.json)
    }

    func testMemoryFailureDoesNotRetryWithoutAVerifiedBudget() async throws {
        let calls = InvocationCounter()
        let interpreter = LocalLLMInterpreter(run: { _, _, _ in
            await calls.increment()
            var metrics = LLMMetrics(); metrics.recovery = "no_automatic_retry_without_verified_memory_budget"
            throw LLMGenerationFailure(code: "runtime_memoryPressure", message: "Memory pressure", metrics: metrics, partialJSON: nil)
        }, publish: { _ in })
        let context = InterpretationContext(now: now, calendar: Calendar(identifier: .gregorian), timeZone: TimeZone(secondsFromGMT: 0)!, locale: Locale(identifier: "ru_RU"))
        do { _ = try await interpreter.interpret(text: "Купить хлеб", context: context); XCTFail("Expected memory failure") } catch { }
        let count = await calls.count
        XCTAssertEqual(count, 1) // No uncontrolled retry, extra result or second native allocation.
        let operation = Task { () async throws -> ReminderDraft in
            withUnsafeCurrentTask { $0?.cancel() }
            return try await interpreter.interpret(text: "Купить хлеб", context: context)
        }
        do { _ = try await operation.value; XCTFail("Expected cancellation") } catch { }
        let afterCancel = await calls.count
        XCTAssertEqual(afterCancel, 1)
    }
}
private actor InvocationCounter {
    private(set) var count = 0
    func increment() { count += 1 }
}

@MainActor
final class Reanalysis604Tests: XCTestCase {
    func test605SequentialReanalysisReplacesAndRemovesOldParameters() async throws {
        var calendar = Calendar(identifier:.gregorian); calendar.timeZone = TimeZone(identifier:"Europe/Moscow")!
        let context = InterpretationContext(now:ISO8601DateFormatter().date(from:"2026-12-01T09:00:00Z")!,calendar:calendar,timeZone:calendar.timeZone,locale:Locale(identifier:"ru_RU"),calendarEnabled:true,calendarID:"fixture")
        let reports = AttemptCapture()
        let interpreter = LocalLLMInterpreter(run:{_, user, _ in
            if user.contains("ошибка") { return LLMGeneration(text:#"{"title":"?","issues":["ambiguous"]}"#) }
            if user.contains("пятницу") { return LLMGeneration(text:#"{"title":"Сходить в магазин","hour":20,"repeatUnit":"weekdays","interval":1,"weekdays":[5]}"#) }
            if user.contains("завтра") { return LLMGeneration(text:#"{"title":"Сходить в магазин","dayOffset":1,"hour":10}"#) }
            return LLMGeneration(text:#"{"title":"Сходить в магазин","dayOffset":0,"hour":0,"relativeMinutes":0}"#)
        },publish:{await reports.save($0)})
        var fields = VoiceTaskFields()
        for source in ["Сходить в магазин", "Сходить в магазин завтра в 10 утра", "Сходить в магазин каждую пятницу в 20:00", "Сходить в магазин"] {
            let draft = try await interpreter.interpret(text:source,context:context)
            fields.apply(draft, calendarAvailable:true, replacingReviewedFields:true)
            if source.contains("завтра") { XCTAssertEqual(fields.date,ISO8601DateFormatter().date(from:"2026-12-02T07:00:00Z")); XCTAssertTrue(fields.alarmEnabled) }
            else if source.contains("пятницу") { XCTAssertEqual(fields.recurrence?.weekdays,[6]); XCTAssertTrue(fields.alarmEnabled) }
            else { XCTAssertNil(fields.date); XCTAssertNil(fields.recurrence); XCTAssertFalse(fields.alarmEnabled); XCTAssertFalse(fields.calendarEnabled) }
        }
        fields.editTitle("Ручное название"); fields.editAlarm(false)
        let before = fields.draft(text:"исходный текст",title:fields.title)
        do { _ = try await interpreter.interpret(text:"ошибка",context:context); XCTFail("Expected rejection") } catch { }
        XCTAssertEqual(fields.draft(text:"исходный текст",title:fields.title),before)
        let saved = await reports.reports
        let terminal = saved.filter { $0.status != .running }
        XCTAssertEqual(terminal.count,5); XCTAssertEqual(Set(terminal.map(\.id)).count,5)
        XCTAssertEqual(terminal.last?.status,.failed); XCTAssertTrue(terminal.last?.json?.contains("ambiguous") == true)
    }

    func testExplicitReanalysisReplacesPriorReviewedFieldsOnlyOnSuccess() {
        var fields = VoiceTaskFields()
        fields.apply(ReminderDraft(sourceText: "Сходить в магазин", title: "Сходить в магазин", date: nil, warnings: [], alarmEnabled: false))
        fields.editTitle("Ручное название"); fields.editAlarm(false); fields.editCalendar(false)
        XCTAssertTrue(fields.hasManualEdits)
        let beforeFailure = fields.draft(text: "Сходить в магазин", title: fields.title)
        // Until a new successful result arrives, all reviewed fields stay intact.
        XCTAssertEqual(beforeFailure.title, "Ручное название")
        let rule = RecurrenceRule(unit: .weekdays, weekdays: [4], timeZoneID: "Europe/Moscow")
        let next = ReminderDraft(sourceText: "Сходить в магазин в 20:00 каждую среду", title: "Сходить в магазин", date: Date(timeIntervalSince1970: 1_900_000_000), warnings: [], alarmEnabled: true, recurrence: rule, calendarEnabled: true)
        fields.apply(next, calendarAvailable: true, replacingReviewedFields: true)
        XCTAssertEqual(fields.title, "Сходить в магазин"); XCTAssertEqual(fields.date, next.date)
        XCTAssertTrue(fields.alarmEnabled); XCTAssertTrue(fields.calendarEnabled)
        XCTAssertEqual(fields.recurrence?.weekdays, [4]); XCTAssertFalse(fields.hasManualEdits)
    }
}

private actor AttemptCapture {
    private(set) var reports: [LLMDiagnostic] = []
    func save(_ report: LLMDiagnostic) { reports.append(report) }
}
