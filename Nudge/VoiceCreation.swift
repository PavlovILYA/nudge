import Foundation
import Observation

/// One confirmation may create at most one durable task, even after partial system failures.
@MainActor @Observable
final class VoiceCreation {
    private(set) var isSaving = false
    private(set) var createdID: UUID?

    func confirm(draft: ReminderDraft, now: Date, alarmEnabled: Bool? = nil, save: (String, Date?) async -> UUID?) async throws -> UUID? {
        guard !isSaving, createdID == nil else { return nil }
        let value = try draft.validated(now: now, alarmEnabled: alarmEnabled)
        isSaving = true
        defer { isSaving = false }
        // Validation may trim for emptiness checks; the visible voice text is saved verbatim.
        createdID = await save(draft.title, value.date)
        return createdID
    }
}

/// Interpretation fills untouched fields; explicit user edits always win.
struct VoiceTaskFields: Sendable {
    private(set) var title = ""
    private var titleEdited = false
    private(set) var date: Date?
    private(set) var datePrecision: TaskDatePrecision = .none
    private(set) var dateTimeZoneID: String?
    private(set) var calendarEnabled = false
    private var calendarEdited = false
    private var calendarPreference: Bool?
    private(set) var alarmEnabled = false
    private(set) var recurrence: RecurrenceRule?
    private var recurrenceEdited = false
    private var dateEdited = false
    private var alarmEdited = false
    private var alarmPreference: Bool?
    var enablesAlarmWithTime: Bool { alarmPreference != false && !(alarmEdited && !alarmEnabled) }

    var hasManualEdits: Bool { titleEdited || dateEdited || alarmEdited || recurrenceEdited || calendarEdited }

    mutating func apply(_ draft: ReminderDraft, calendarAvailable: Bool? = nil, replacingReviewedFields: Bool = false) {
        if replacingReviewedFields { self = VoiceTaskFields() }
        if !titleEdited { title = draft.title }
        if !dateEdited { date = draft.date; datePrecision = draft.datePrecision; dateTimeZoneID = draft.dateTimeZoneID }
        if !calendarEdited {
            calendarPreference = draft.calendarPreference
            if dateEdited, let calendarAvailable {
                calendarEnabled = TaskDateRules.defaults(date: date, precision: datePrecision, calendar: calendarPreference, calendarAvailable: calendarAvailable).calendar
            } else { calendarEnabled = draft.calendarEnabled ?? false }
        }
        if !dateEdited && !alarmEdited { alarmEnabled = draft.alarmEnabled; alarmPreference = draft.alarmPreference }
        if !recurrenceEdited { recurrence = draft.recurrence }
    }
    func draft(text: String, title: String? = nil, warnings: [ReminderDraft.Warning] = []) -> ReminderDraft {
        ReminderDraft(sourceText: text, title: title ?? text, date: date, warnings: warnings, alarmEnabled: alarmEnabled, recurrence: recurrence, datePrecision: date == nil ? .none : datePrecision == .none ? .time : datePrecision, calendarEnabled: calendarEnabled, dateTimeZoneID: dateTimeZoneID, alarmPreference: alarmPreference, calendarPreference: calendarPreference)
    }

    mutating func editTitle(_ value: String) { title = value; titleEdited = true }
    mutating func editPrecision(_ value: TaskDatePrecision) { datePrecision = value; dateEdited = true }
    mutating func editCalendar(_ value: Bool) { calendarEnabled = value; calendarPreference = value; calendarEdited = true }
    mutating func editRecurrence(_ value: RecurrenceRule?) { recurrence = value; recurrenceEdited = true }
    mutating func editDate(_ value: Date?, calendarAvailable: Bool? = nil) {
        date = value
        if value == nil { datePrecision = .none } else if datePrecision == .none { datePrecision = .day }
        dateEdited = true
        if let calendarAvailable {
            calendarEnabled = TaskDateRules.defaults(date: date, precision: datePrecision, calendar: calendarPreference, calendarAvailable: calendarAvailable).calendar
        }
    }
    mutating func editAlarm(_ value: Bool) { alarmEnabled = value; alarmEdited = true }
}
