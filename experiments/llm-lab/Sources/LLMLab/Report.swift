import Foundation

struct AttemptResult: Encodable {
    let runID: String
    let testID: String
    let category: String
    let mode: String
    let source: String
    let normalizedText: String
    let expected: ExpectedResult
    let rawJSON: String?
    let rawFields: [String:String]?
    let actual: DraftSnapshot?
    let error: String?
    let diagnostic: LLMDiagnostic?
    let modelSHA256: String
    let runtimeCommit: String
    let modelRevision: String
    let promptVersion: String
    var contract = "flat-0.6.0.6"
    let nativeInferenceCompleted: Bool
    let modelVerified: Bool
    let fixtureProvenance: String?
    let classification: Classification
    let differences: [String]
    let wallMS: Double
    var trace: ContractTrace? = nil
    var errorCode: String? = nil
    var errorCategories: [String] = []
    var provenance: AttemptProvenance?
    var preparationMS: Double?
    var promptBytes: Int?
    var grammarBytes: Int?
    var failureStage: String?
    var nativeCallStarted: Bool?
}
func parsedRawFields(_ json: String?) -> [String:String]? {
    guard let json, let value = try? JSONSerialization.jsonObject(with:Data(json.utf8)) as? [String:Any] else { return nil }
    return value.mapValues { String(describing:$0) }
}
func percentile(_ values: [Double], _ p: Double) -> Double? {
    guard !values.isEmpty else { return nil }
    let sorted = values.sorted(); return sorted[max(0,min(sorted.count-1,Int(ceil(Double(sorted.count)*p))-1))]
}
func median(_ values: [Double]) -> Double? {
    guard !values.isEmpty else { return nil }
    let sorted = values.sorted(), middle = sorted.count / 2
    return sorted.count.isMultiple(of:2) ? (sorted[middle-1] + sorted[middle]) / 2 : sorted[middle]
}
func renderReport(_ rows: [AttemptResult], runID: String) -> String {
    let correct = rows.filter { $0.classification.correct }.count
    let nativeRows = rows.filter { $0.mode == "native" }
    let times = nativeRows.compactMap { $0.diagnostic?.metrics.totalMS }
    func ms(_ value: Double?) -> String { value.map { String(format:"%.1f ms",$0) } ?? "unavailable" }
    let mean = times.isEmpty ? nil : times.reduce(0,+)/Double(times.count)
    var report = "# LLM Lab \(runID)\n\nContract: \(rows.first?.contract ?? "unavailable"). Fixed contexts; exact final draft comparison.\n\n"
    report += "Correct: \(correct)/\(rows.count) (\(String(format:"%.1f",100*Double(correct)/Double(max(1,rows.count))))%). Safe rejections count only for rejection oracles with matching semantic error codes.\n\n"
    report += "| Classification | Count |\n|---|---:|\n"
    for value in Classification.allCases { report += "| \(value.rawValue) | \(rows.filter { $0.classification == value }.count) |\n" }
    report += "\nNative measured attempts (including failures): \(times.count)/\(nativeRows.count). Runtime mean: \(ms(mean)); median: \(ms(median(times))); p95 (nearest rank): \(ms(percentile(times,0.95))). These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.\n\n"
    report += "## Categories\n\n| Category | Correct | Total |\n|---|---:|---:|\n"
    for category in Set(rows.map(\.category)).sorted() {
        let subset = rows.filter { $0.category == category }
        report += "| \(category) | \(subset.filter { $0.classification.correct }.count) | \(subset.count) |\n"
    }
    report += "\n## Cases\n\n| Case | Classification |\n|---|---|\n"
    for row in rows { report += "| \(row.testID) | \(row.classification.rawValue) |\n" }
    for row in rows {
        report += "\n## \(row.testID): \(row.classification.rawValue)\n\nInput: \(row.source)\n\nNormalized: \(row.normalizedText)\n\n"
        report += "Expected:\n```json\n\(pretty(row.expected))\n```\nActual:\n```json\n\(pretty(row.actual))\n```\n"
        report += "Error: \(row.error ?? "none")\n\nDifferences: \(row.differences.isEmpty ? "none" : row.differences.joined(separator:"; "))\n\n"
        report += "Original generation (before Swift normalization):\n```json\n\(row.rawJSON ?? "unavailable — no generated JSON")\n```\n"
        report += "Diagnostics:\n```text\n\(row.diagnostic?.report(includeJSON:false) ?? "unavailable")\n```\n"
    }
    return report
}
func pretty<T: Encodable>(_ value: T) -> String {
    let encoder = JSONEncoder(); encoder.outputFormatting = [.prettyPrinted,.sortedKeys,.withoutEscapingSlashes]
    return (try? encoder.encode(value)).map { String(decoding:$0,as:UTF8.self) } ?? "unavailable"
}

struct AttemptProvenance: Encodable {
    let sourceCommit: String?
    let promptVersion: String
    let promptHash: String?
    let grammarVersion: String
    let grammarHash: String?
    let resolverSourceHashes: [String:String]
}
