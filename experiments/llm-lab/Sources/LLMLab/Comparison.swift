import Foundation

enum Classification: String, Codable, CaseIterable {
    case pass = "PASS", safeRejection = "SAFE_REJECTION", falseRejection = "FALSE_REJECTION"
    case wrongAcceptance = "WRONG_ACCEPTANCE", unexpectedSuccess = "UNEXPECTED_SUCCESS", runtimeFailure = "RUNTIME_FAILURE"
    var correct: Bool { self == .pass || self == .safeRejection }
}
struct Evaluation {
    let classification: Classification
    let differences: [String]
}
func evaluate(expected: ExpectedResult, actual: DraftSnapshot?, errorCode: String?, runtimeFailure: Bool, normalizations: [String], normalizedText: String? = nil) -> Evaluation {
    if runtimeFailure { return Evaluation(classification:.runtimeFailure,differences:["Inference did not complete: \(errorCode ?? "unknown")"]) }
    guard let actual else {
        if expected.outcome == "rejection", let code = errorCode, expected.errorCodes?.contains(code) == true {
            return Evaluation(classification:.safeRejection,differences:[])
        }
        return Evaluation(classification:.falseRejection,differences:["Expected \(expected.outcome); rejected with \(errorCode ?? "missing error code")"])
    }
    guard expected.outcome == "draft", let target = expected.draft else { return Evaluation(classification:.unexpectedSuccess,differences:["Expected rejection; got a draft"]) }
    var differences: [String] = []
    func compare<T: Equatable>(_ name: String, _ expected: T, _ value: T) {
        if expected != value { differences.append("\(name): expected=\(expected), actual=\(value)") }
    }
    compare("title",target.title,actual.title)
    compare("date",target.date.flatMap { ISO8601DateFormatter().date(from:$0) },actual.date.flatMap { ISO8601DateFormatter().date(from:$0) })
    compare("precision",target.precision,actual.precision); compare("alarm",target.alarm,actual.alarm)
    compare("calendar",target.calendar,actual.calendar)
    if let targetRule = target.recurrence, let actualRule = actual.recurrence {
        compare("recurrence.unit",targetRule.unit,actualRule.unit)
        compare("recurrence.interval",targetRule.interval,actualRule.interval)
        compare("recurrence.weekdays",targetRule.weekdays.sorted(),actualRule.weekdays.sorted())
        compare("recurrence.monthDay",targetRule.monthDay,actualRule.monthDay)
    } else { compare("recurrence",target.recurrence,actual.recurrence) }
    if let target = expected.normalizedText { compare("normalizedText",Optional(target),normalizedText) }
    for note in expected.requiredNormalizations ?? [] where !normalizations.contains(note) { differences.append("Missing normalization: \(note)") }
    return Evaluation(classification:differences.isEmpty ? .pass : .wrongAcceptance,differences:differences)
}

/// Descriptive failure categories, not an unsupported causal attribution to LLM/Swift.
func failureCategories(_ evaluation: Evaluation, expected: DraftSnapshot?, actual: DraftSnapshot?, code: String?, context: InterpretationContext) -> [String] {
    guard !evaluation.classification.correct else { return [] }
    var result = Set<String>()
    for diff in evaluation.differences {
        if diff.hasPrefix("title:") { result.insert("title") }
        if diff.hasPrefix("alarm:") { result.insert("alarm") }
        if diff.hasPrefix("calendar:") { result.insert("calendar") }
        if diff.hasPrefix("recurrence") { result.insert("recurrence") }
        if diff.hasPrefix("recurrence.weekdays:") { result.insert("weekdays") }
        if diff.hasPrefix("precision:") { result.insert(expected?.precision == "time" ? "time" : "date") }
        if diff.hasPrefix("date:") {
            var calendar = context.calendar; calendar.timeZone = context.timeZone
            if let e = expected?.date.flatMap({ ISO8601DateFormatter().date(from: $0) }),
               let a = actual?.date.flatMap({ ISO8601DateFormatter().date(from: $0) }) {
                if !calendar.isDate(e, inSameDayAs: a) { result.insert("date") }
                if calendar.dateComponents([.hour,.minute], from:e) != calendar.dateComponents([.hour,.minute], from:a) { result.insert("time") }
            } else { result.insert("date"); if expected?.precision == "time" { result.insert("time") } }
        }
    }
    if let code {
        if code == "json_invalid" { result.insert("json_structure") }
        else if code.hasPrefix("json_") { result.insert("json_schema") }
        else if code == "parameters_conflict" { result.insert("parameter_conflict") }
        else if evaluation.classification == .runtimeFailure { result.insert("runtime") }
        else { result.insert("semantic_processing") }
    }
    return result.sorted()
}

/// Foundation's JSONSerialization reports Cocoa 3840 rather than DecodingError.
/// Neither malformed syntax nor a non-object JSON root is a runtime failure.
func schemaFailureCode(_ error: Error, jsonValid: Bool) -> String? {
    let cocoa = error as NSError
    guard error is DecodingError || (cocoa.domain == NSCocoaErrorDomain && cocoa.code == 3840) else { return nil }
    return jsonValid ? "json_schema_field" : "json_invalid"
}
