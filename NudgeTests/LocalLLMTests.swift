import Foundation
import XCTest
@testable import Nudge

final class LocalLLMTests: XCTestCase {
    private func context(now: String = "2026-12-01T09:00:00Z", zone: String = "Europe/Moscow", calendarEnabled: Bool = true) -> InterpretationContext {
        var cal = Calendar(identifier: .gregorian)
        cal.timeZone = TimeZone(identifier: zone)!
        return InterpretationContext(now: ISO8601DateFormatter().date(from: now)!, calendar: cal, timeZone: cal.timeZone, locale: Locale(identifier: "ru_RU"), calendarEnabled: calendarEnabled, calendarID: "selected")
    }
    private func reply(_ changes: [String: Any] = [:]) throws -> String {
        var object: [String: Any] = Dictionary(uniqueKeysWithValues: LLMReminderIntent.Key.allCases.map { ($0.rawValue, NSNull()) })
        object["title"] = "Купить молока"; object["temporal"] = "none"; object["weekdays"] = [Int](); object["issues"] = [String]()
        changes.forEach { object[$0.key] = $0.value }
        return String(decoding: try JSONSerialization.data(withJSONObject: object), as: UTF8.self)
    }
    private func interpret(_ changes: [String: Any] = [:], context: InterpretationContext? = nil) async throws -> ReminderDraft {
        let json = try reply(changes)
        return try await LocalLLMInterpreter { _, _, _ in json }.interpret(text: "Полный исходный запрос", context: context ?? self.context())
    }
    func testNoneDayTimeAndExplicitPreferences() async throws {
        let plain = try await interpret()
        XCTAssertNil(plain.date); XCTAssertFalse(plain.alarmEnabled); XCTAssertEqual(plain.calendarEnabled, false)
        let day = try await interpret(["temporal": "day", "month": 12, "day": 3])
        XCTAssertEqual(day.date, ISO8601DateFormatter().date(from: "2026-12-02T21:00:00Z"))
        XCTAssertEqual(day.datePrecision, .day); XCTAssertFalse(day.alarmEnabled); XCTAssertEqual(day.calendarEnabled, true)
        XCTAssertNoThrow(try day.validated(now: context().now))
        let timed = try await interpret(["temporal": "time", "dayOffset": 1, "hour": 10])
        XCTAssertEqual(timed.date, ISO8601DateFormatter().date(from: "2026-12-02T07:00:00Z"))
        XCTAssertTrue(timed.alarmEnabled); XCTAssertEqual(timed.calendarEnabled, true)
        let explicit = try await interpret(["temporal": "time", "dayOffset": 1, "hour": 10, "alarm": false, "calendar": false])
        XCTAssertFalse(explicit.alarmEnabled); XCTAssertEqual(explicit.calendarEnabled, false)
        let unavailable = try await interpret(["temporal": "time", "hour": 18], context: context(calendarEnabled: false))
        XCTAssertEqual(unavailable.calendarEnabled, false)
        let raw = try JSONDecoder().decode(LLMReminderIntent.self, from: Data(reply().utf8))
        XCTAssertNil(raw.alarm); XCTAssertNil(raw.calendar)
    }
    func testTimeOnlyRolloverRelativeAndWeekdays() async throws {
        let next = try await interpret(["temporal": "time", "hour": 18], context: context(now: "2026-12-01T17:00:00Z"))
        XCTAssertEqual(next.date, ISO8601DateFormatter().date(from: "2026-12-02T15:00:00Z"))
        let relative = try await interpret(["temporal": "relative", "relativeMinutes": 45])
        XCTAssertEqual(relative.date, context().now.addingTimeInterval(2700)); XCTAssertTrue(relative.alarmEnabled)
        let weekly = try await interpret(["temporal": "time", "weekday": 3, "hour": 18, "repeatUnit": "weekdays", "interval": 1, "weekdays": [3]])
        XCTAssertEqual(weekly.recurrence?.weekdays, [3]); XCTAssertEqual(weekly.date, ISO8601DateFormatter().date(from: "2026-12-01T15:00:00Z"))
        let monthly = try await interpret(["repeatUnit": "months", "interval": 1, "monthDay": 5])
        XCTAssertEqual(monthly.datePrecision, .day); XCTAssertFalse(monthly.alarmEnabled)
        XCTAssertEqual(monthly.date, ISO8601DateFormatter().date(from: "2026-12-04T21:00:00Z"))
        let minutes = try await interpret(["repeatUnit": "minutes", "interval": 5])
        XCTAssertEqual(minutes.date, context().now.addingTimeInterval(300)); XCTAssertEqual(minutes.recurrence?.unit, .minutes)
    }
    func testInvalidPastContradictoryAndIncompleteResponses() async throws {
        let invalid: [[String: Any]] = [
            ["temporal": "day", "year": 2026, "month": 2, "day": 30],
            ["temporal": "day", "month": 11, "day": 30],
            ["temporal": "time", "dayOffset": 0, "hour": 9],
            ["repeatUnit": "minutes", "interval": 0],
            ["repeatUnit": "unknown", "interval": 1],
            ["temporal": "relative", "relativeMinutes": -5],
            ["issues": ["ambiguous"]], ["temporal": "none", "hour": 9], ["calendar": true]
        ]
        for value in invalid {
            do { _ = try await interpret(value); XCTFail("Unsafe response accepted") } catch { }
        }
        for json in ["not JSON", "{}", "{\"title\":\"x\"}"] {
            do { _ = try await LocalLLMInterpreter { _, _, _ in json }.interpret(text: "x", context: context()); XCTFail("Missing fields accepted") } catch { }
        }
        var missing = try JSONSerialization.jsonObject(with: Data(reply().utf8)) as! [String: Any]
        missing.removeValue(forKey: "calendar")
        XCTAssertThrowsError(try JSONDecoder().decode(LLMReminderIntent.self, from: JSONSerialization.data(withJSONObject: missing)))
        let needsTime = try await interpret(["temporal": "day", "dayOffset": 1, "alarm": true])
        XCTAssertTrue(needsTime.alarmEnabled); XCTAssertTrue(needsTime.warnings.contains(.missingTime))
        XCTAssertFalse(needsTime.canCreate(now: context().now, alarmEnabled: true))
    }
    func testTimezoneAndDSTInvalidWallClock() async throws {
        do {
            _ = try await interpret(["temporal": "time", "year": 2027, "month": 3, "day": 14, "hour": 2, "minute": 30], context: context(now: "2027-03-13T15:00:00Z", zone: "America/New_York"))
            XCTFail("Nonexistent wall clock accepted")
        } catch { }
        do {
            _ = try await interpret(["temporal": "time", "hour": 2, "minute": 30], context: context(now: "2027-03-13T15:00:00Z", zone: "America/New_York"))
            XCTFail("Rollover shifted a nonexistent clock time")
        } catch { }
        let tokyo = try await interpret(["temporal": "time", "dayOffset": 1, "hour": 10], context: context(zone: "Asia/Tokyo"))
        XCTAssertEqual(tokyo.date, ISO8601DateFormatter().date(from: "2026-12-02T01:00:00Z"))
    }
    func testLateCancelledReplyCannotReplaceASecondInterpretation() async throws {
        let json = try reply()
        let gate = DelayedReply()
        let interpreter = LocalLLMInterpreter { _, user, _ in
            if user.contains("slow") { return await gate.wait() }
            return json
        }
        let context = context()
        let first = Task { try await interpreter.interpret(text: "slow", context: context) }
        while !(await gate.isWaiting) { await Task.yield() }
        let second = try await interpreter.interpret(text: "new request", context: context)
        first.cancel()
        await gate.release(json)
        do { _ = try await first.value; XCTFail("Stale reply accepted") } catch is CancellationError { } catch { XCTFail("Unexpected error") }
        XCTAssertEqual(second.sourceText, "new request")
    }

    func testCancellationNeverReturnsACompletedDraft() async throws {
        let json = try reply()
        let interpreter = LocalLLMInterpreter { _, _, _ in json }
        let context = context()
        let operation = Task { () async throws -> ReminderDraft in
            withUnsafeCurrentTask { $0?.cancel() }
            return try await interpreter.interpret(text: "request", context: context)
        }
        do { _ = try await operation.value; XCTFail("Cancelled result accepted") } catch is CancellationError { } catch { XCTFail("Unexpected error") }
    }
}

@MainActor
final class LLMEditingTests: XCTestCase {
    func testDateEditsRecomputeOnlyUntouchedCalendarDefault() {
        var fields = VoiceTaskFields()
        let date = Date(timeIntervalSince1970: 1_900_000_000)
        fields.apply(ReminderDraft(sourceText: "plain", title: "Task", date: nil, warnings: [], calendarEnabled: false), calendarAvailable: true)
        fields.editDate(date, calendarAvailable: true)
        XCTAssertTrue(fields.calendarEnabled)
        fields.editCalendar(false)
        fields.editDate(date.addingTimeInterval(86400), calendarAvailable: true)
        XCTAssertFalse(fields.calendarEnabled)
        var explicit = VoiceTaskFields()
        explicit.apply(ReminderDraft(sourceText: "no calendar", title: "Task", date: nil, warnings: [], calendarEnabled: false, calendarPreference: false), calendarAvailable: true)
        explicit.editDate(date, calendarAvailable: true)
        XCTAssertFalse(explicit.calendarEnabled)
    }

    func testManualParametersAndVisibleTitleWinAgainstLateAnalysis() {
        var fields = VoiceTaskFields()
        let date = Date(timeIntervalSince1970: 1_900_000_000)
        fields.apply(ReminderDraft(sourceText: "first", title: "Parsed", date: date, warnings: []))
        fields.editTitle("User title"); fields.editDate(date.addingTimeInterval(600)); fields.editPrecision(.day)
        fields.editAlarm(false); fields.editCalendar(false); fields.editRecurrence(RecurrenceRule(unit: .days, interval: 3))
        fields.apply(ReminderDraft(sourceText: "new", title: "Late model title", date: date.addingTimeInterval(1200), warnings: [], alarmEnabled: true, calendarEnabled: true))
        let snapshot = fields.draft(text: "new", title: fields.title)
        XCTAssertEqual(snapshot.title, "User title"); XCTAssertEqual(snapshot.date, date.addingTimeInterval(600))
        XCTAssertEqual(snapshot.datePrecision, .day); XCTAssertFalse(snapshot.alarmEnabled); XCTAssertEqual(snapshot.calendarEnabled, false)
        XCTAssertEqual(snapshot.recurrence?.interval, 3)
    }
}

private actor DelayedReply {
    private var continuation: CheckedContinuation<String, Never>?
    var isWaiting: Bool { continuation != nil }
    func wait() async -> String { await withCheckedContinuation { continuation = $0 } }
    func release(_ value: String) { continuation?.resume(returning: value); continuation = nil }
}
