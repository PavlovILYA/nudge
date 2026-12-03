import Foundation

struct LabError: LocalizedError {
    let message: String
    init(_ message: String) { self.message = message }
    var errorDescription: String? { message }
}
struct ExpectedRule: Codable, Equatable {
    let unit: String
    let interval: Int
    let weekdays: [Int]
    let monthDay: Int?
}
struct DraftSnapshot: Codable, Equatable {
    let title: String
    let date: String?
    let precision: String
    let alarm: Bool
    let calendar: Bool
    let recurrence: ExpectedRule?
    init(_ draft: ReminderDraft) {
        title = draft.title; date = draft.date?.ISO8601Format(); precision = draft.datePrecision.rawValue
        alarm = draft.alarmEnabled; calendar = draft.calendarEnabled ?? false
        recurrence = draft.recurrence.map { ExpectedRule(unit:$0.unit.rawValue,interval:$0.interval,weekdays:$0.weekdays.sorted(),monthDay:$0.monthDay) }
    }
}
struct ExpectedResult: Codable {
    let outcome: String
    let draft: DraftSnapshot?
    let errorCodes: [String]?
    let requiredNormalizations: [String]?
    var normalizedText: String? = nil
}
struct LabCase: Codable {
    let id: String
    let category: String
    let text: String
    let now: String
    let timeZone: String
    let locale: String
    let calendarAvailable: Bool
    let fixture: String
    let expected: ExpectedResult
    func context() throws -> InterpretationContext {
        guard let now = ISO8601DateFormatter().date(from:now), let zone = TimeZone(identifier:timeZone), !locale.isEmpty else { throw LabError("Invalid fixed context: \(id)") }
        var calendar = Calendar(identifier:.gregorian); calendar.timeZone = zone
        return InterpretationContext(now:now,calendar:calendar,timeZone:zone,locale:Locale(identifier:locale),calendarEnabled:calendarAvailable,calendarID:calendarAvailable ? "lab-calendar" : nil)
    }
}
struct Fixture: Decodable { let provenance: String; let json: String }
struct Dataset: Decodable {
    let schemaVersion: Int
    let contract: String
    let cases: [LabCase]
    func validate(fixtures: [String:Fixture]) throws {
        guard schemaVersion == 1, contract == "flat-0.6.0.6", !cases.isEmpty else { throw LabError("Unsupported/empty dataset") }
        var ids = Set<String>()
        for item in cases {
            guard !item.id.isEmpty, ids.insert(item.id).inserted, !item.category.isEmpty, !item.text.isEmpty, fixtures[item.fixture] != nil else { throw LabError("Duplicate/invalid case or missing fixture: \(item.id)") }
            _ = try item.context()
            switch item.expected.outcome {
            case "draft":
                guard let draft = item.expected.draft, !draft.title.isEmpty, ["none","day","time"].contains(draft.precision),
                      (draft.date == nil) == (draft.precision == "none"), !draft.alarm || draft.precision == "time", draft.date != nil || !draft.calendar,
                      draft.date.map({ ISO8601DateFormatter().date(from:$0) != nil }) ?? true,
                      item.expected.errorCodes == nil else { throw LabError("Incomplete/invalid draft oracle: \(item.id)") }
                if let rule = draft.recurrence {
                    guard let unit = RecurrenceRule.Unit(rawValue:rule.unit), draft.date != nil else { throw LabError("Invalid recurrence oracle: \(item.id)") }
                    do { try RecurrenceRule(unit:unit,interval:rule.interval,weekdays:rule.weekdays,monthDay:rule.monthDay,timeZoneID:item.timeZone).validate() }
                    catch { throw LabError("Invalid recurrence oracle: \(item.id)") }
                }
            case "rejection":
                guard item.expected.draft == nil, item.expected.errorCodes?.isEmpty == false else { throw LabError("Rejection needs allowed semantic codes: \(item.id)") }
            default: throw LabError("Invalid expected outcome: \(item.id)")
            }
        }
    }
}
struct SmokeSuite: Decodable { let schemaVersion: Int; let caseIDs: [String] }
