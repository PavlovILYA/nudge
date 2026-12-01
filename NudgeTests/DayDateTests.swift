import SwiftData
import XCTest
@testable import Nudge

@MainActor
final class DayDateTests: XCTestCase {
    private let zone = TimeZone(identifier: "America/New_York")!
    private func date(_ value: String) -> Date { ISO8601DateFormatter().date(from: value)! }

    func testRecurringAnchorMatchesAcceptedWriteBeforeLocalAcknowledgement() {
        let old = Date(timeIntervalSince1970: 1_900_000_000)
        let desired = old.addingTimeInterval(7 * 86400)
        var request = CalendarRequest(id: UUID(), title: "Series", date: desired, calendarID: "cal", eventID: "event", externalID: nil, previousDate: old, allowCreate: false)
        request.recurrence = RecurrenceRule(unit: .weeks)
        XCTAssertEqual(request.anchorRank(old, allDay: false), 0)
        XCTAssertEqual(request.anchorRank(desired, allDay: false), 1)
        XCTAssertNil(request.anchorRank(desired.addingTimeInterval(86400), allDay: false))
    }

    func testDayAllowsTodayButRejectsYesterdayAndAlarm() throws {
        let now = date("2027-03-14T18:00:00Z")
        let today = date("2027-03-14T05:00:00Z")
        XCTAssertNoThrow(try TaskDateRules.validate(date: today, precision: .day, alarmEnabled: false, now: now, timeZone: zone))
        XCTAssertThrowsError(try TaskDateRules.validate(date: today.addingTimeInterval(-86400), precision: .day, alarmEnabled: false, now: now, timeZone: zone))
        XCTAssertThrowsError(try TaskDateRules.validate(date: now.addingTimeInterval(86400), precision: .day, alarmEnabled: true, now: now, timeZone: zone))
        XCTAssertThrowsError(try TaskDateRules.validate(date: now.addingTimeInterval(-1), precision: .time, alarmEnabled: false, now: now))
        XCTAssertThrowsError(try TaskDateRules.validate(date: nil, precision: .time, alarmEnabled: false, now: now))
        XCTAssertThrowsError(try TaskDateRules.validate(date: now, precision: .none, alarmEnabled: false, now: now))
        XCTAssertThrowsError(try TaskDateRules.validate(date: Date(timeIntervalSince1970: .infinity), precision: .day, alarmEnabled: false, now: now))
    }

    func testDefaultsKeepDayAlarmOffAndHonorExplicitChoice() {
        let day = date("2027-03-14T18:00:00Z")
        XCTAssertFalse(TaskDateRules.defaults(date: day, precision: .day, calendarAvailable: true).alarm)
        XCTAssertTrue(TaskDateRules.defaults(date: day, precision: .day, calendarAvailable: true).calendar)
        XCTAssertTrue(TaskDateRules.defaults(date: day, precision: .time, calendarAvailable: false).alarm)
        XCTAssertFalse(TaskDateRules.defaults(date: day, precision: .day, calendar: false, calendarAvailable: true).calendar)
        XCTAssertFalse(TaskDateRules.defaults(date: nil, precision: .none, alarm: true, calendar: true, calendarAvailable: true).calendar)
    }

    func testAllDayEventSpansOneLocalDayAcrossDSTAndMatchesPrecision() {
        let day = date("2027-03-14T18:00:00Z")
        let request = CalendarRequest(id: UUID(), title: "Day", date: day, calendarID: "calendar", eventID: nil,
            externalID: nil, previousDate: nil, allowCreate: true, isAllDay: true, timeZoneID: zone.identifier)
        XCTAssertEqual(request.startDate, date("2027-03-14T05:00:00Z"))
        XCTAssertEqual(request.endDate, date("2027-03-15T04:00:00Z"))
        XCTAssertTrue(request.matchesContent(title: request.title, start: request.startDate, end: request.endDate, notes: request.notes, hasAlarms: false, allDay: true))
        XCTAssertFalse(request.matchesContent(title: request.title, start: request.startDate, end: request.endDate, notes: request.notes, hasAlarms: false, allDay: false))
    }

    func testLegacyNilPrecisionSurvivesDiskReopen() throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: directory) }
        let configuration = ModelConfiguration(url: directory.appendingPathComponent("legacy.store"))
        do {
            let container = try ModelContainer(for: Reminder.self, configurations: configuration)
            let context = ModelContext(container)
            let timed = try Reminder(title: "Legacy timed", scheduledAt: .now.addingTimeInterval(3600))
            timed.datePrecisionID = nil
            timed.dateTimeZoneID = nil
            context.insert(timed)
            context.insert(try Reminder(title: "Legacy undated"))
            try context.save()
        }
        let reopened = try ModelContainer(for: Reminder.self, configurations: configuration)
        let items = try ModelContext(reopened).fetch(FetchDescriptor<Reminder>())
        XCTAssertEqual(items.first { $0.title == "Legacy timed" }?.datePrecision, .time)
        XCTAssertEqual(items.first { $0.title == "Legacy undated" }?.datePrecision, TaskDatePrecision.none)
    }

    func testDayToTimedEditKeepsCalendarIdentity() async throws {
        let context = ModelContext(try ModelContainer(for: Reminder.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true)))
        var requests: [CalendarRequest] = []
        let calendar = CalendarService(hasAccess: { true }, upsert: { request in
            requests.append(request)
            return CalendarIdentity(eventID: "same-event", externalID: "same-external", calendarID: "calendar")
        }, remove: { _ in XCTFail("Edit must update the linked event") })
        let alarms = AlarmService(schedule: { _, _, _, _ in XCTFail("No alarm requested") }, cancel: { _ in }, scheduledAlarms: { [:] })
        let store = ReminderStore(context: context, alarms: alarms, calendar: calendar)
        let tomorrow = Date.now.addingTimeInterval(86400)
        let created = await store.create(title: "Day", date: tomorrow, calendarEnabled: true, calendarID: "calendar", datePrecision: .day)
        XCTAssertTrue(created)
        let reminder = try XCTUnwrap(context.fetch(FetchDescriptor<Reminder>()).first)
        XCTAssertEqual(reminder.datePrecision, .day)
        XCTAssertFalse(reminder.alarmEnabled)
        XCTAssertTrue(requests[0].isAllDay)
        let edited = await store.edit(id: reminder.id, title: "Timed", date: tomorrow, sound: reminder.sound,
            calendarEnabled: true, calendarID: "other", alarmEnabled: false, datePrecision: .time)
        XCTAssertTrue(edited)
        XCTAssertEqual(requests.count, 2)
        XCTAssertFalse(requests[1].isAllDay)
        XCTAssertFalse(requests[1].allowCreate)
        XCTAssertEqual(requests[1].eventID, "same-event")
        XCTAssertEqual(requests[1].id, requests[0].id)
        XCTAssertEqual(reminder.calendarEventID, "same-event")
        let dayAgain = await store.edit(id: reminder.id, title: "Day again", date: tomorrow, sound: reminder.sound,
            calendarEnabled: true, calendarID: "other", alarmEnabled: false, datePrecision: .day)
        XCTAssertTrue(dayAgain)
        XCTAssertEqual(requests.count, 3)
        XCTAssertTrue(requests[2].isAllDay)
        XCTAssertEqual(requests[2].eventID, "same-event")
        XCTAssertFalse(requests[2].allowCreate)
        let alarmEnabled = await store.enableAlarm(id: reminder.id)
        XCTAssertFalse(alarmEnabled)
        XCTAssertFalse(reminder.alarmEnabled)
    }
}
