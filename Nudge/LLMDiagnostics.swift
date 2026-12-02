import Foundation
import Darwin
import os
import Observation
import Synchronization

/// Process measurements are separate: RSS != physical footprint != app memory headroom.
struct LLMMemorySample: Codable, Sendable, Equatable {
    var at = Date()
    var phase: String
    var rssBytes: UInt64?
    var footprintBytes: UInt64?
    var availableBytes: UInt64?
    var description: String {
        func mb(_ bytes: UInt64?) -> String { bytes.map { String($0 / 1_048_576) } ?? "unavailable" }
        return "\(phase)@\(at.ISO8601Format()) rss_mb=\(mb(rssBytes)) footprint_mb=\(mb(footprintBytes)) available_mb=\(mb(availableBytes))"
    }
    static func capture(_ phase: String) -> Self {
        var sample = Self(phase: phase)
        var info = mach_task_basic_info()
        var count = mach_msg_type_number_t(MemoryLayout<mach_task_basic_info>.size / MemoryLayout<integer_t>.size)
        let capacity = Int(count)
        let status = withUnsafeMutablePointer(to: &info) {
            $0.withMemoryRebound(to: integer_t.self, capacity: capacity) { task_info(mach_task_self_, task_flavor_t(MACH_TASK_BASIC_INFO), $0, &count) }
        }
        if status == KERN_SUCCESS { sample.rssBytes = UInt64(info.resident_size) }
        var vm = task_vm_info_data_t()
        var vmCount = mach_msg_type_number_t(MemoryLayout<task_vm_info_data_t>.size / MemoryLayout<integer_t>.size)
        let vmCapacity = Int(vmCount)
        let vmStatus = withUnsafeMutablePointer(to: &vm) {
            $0.withMemoryRebound(to: integer_t.self, capacity: vmCapacity) { task_info(mach_task_self_, task_flavor_t(TASK_VM_INFO), $0, &vmCount) }
        }
        if vmStatus == KERN_SUCCESS { sample.footprintBytes = UInt64(vm.phys_footprint) }
#if os(iOS)
        sample.availableBytes = UInt64(os_proc_available_memory())
#endif
        return sample
    }
}

/// The UI may record a pressure signal while a synchronous native call owns the actor thread.
/// No pointer crosses this lock; native destruction still happens only on LlamaRuntime's executor.
final class LLMRuntimeControl: Sendable {
    enum Phase: String, Codable, Sendable { case idle, loading, prefill, generation, cancelling, releasing }
    private struct State: Sendable {
        var id: UUID?
        var phase: Phase = .idle
        var warnings: [LLMMemorySample] = []
        var warningCount = 0
    }
    private let state = Mutex(State())
    func begin(_ id: UUID) -> Bool {
        state.withLock { value in
            guard value.id == nil else { return false }
            value = State(id: id, phase: .loading); return true
        }
    }
    var currentPhase: Phase { state.withLock { $0.phase } }
    var currentID: UUID? { state.withLock { $0.id } }
    func phase(_ phase: Phase) { state.withLock { $0.phase = phase } }
    func warning() -> (UUID, LLMMemorySample)? {
        var snapshot = LLMMemorySample.capture("warning")
        return state.withLock { value in
            guard let id = value.id else { return nil }
            snapshot.phase = "warning_" + value.phase.rawValue
            value.warningCount += 1
            if value.warnings.count < 8 { value.warnings.append(snapshot) }
            return (id, snapshot)
        }
    }
    func pressure() -> (samples: [LLMMemorySample], count: Int) { state.withLock { ($0.warnings, $0.warningCount) } }
    func finish() { state.withLock { $0 = State() } }
}

struct LLMDiagnosticSummary: Identifiable, Sendable {
    let id: UUID
    let startedOn: Date
    let status: LLMDiagnostic.Status
    let errorCode: String?
    let engine: String
}

/// Atomic JSONL snapshots, at most 100 unique attempts / 24h. Rich records exist only transiently during I/O.
actor LLMDiagnosticHistory {
    static let detailedKey = "llmDetailedDiagnostics"
    static let live = LLMDiagnosticHistory(directory: URL.applicationSupportDirectory.appendingPathComponent("NudgeDiagnostics"), detailed: UserDefaults.standard.bool(forKey: detailedKey))
    private let directory: URL
    private let sessionID: UUID
    private var detailed: Bool
    private var clearedBefore = Date.distantPast
    private var file: URL { directory.appendingPathComponent("attempts.jsonl") }
    // 100 records; detailed source/JSON are capped at 32 KiB each, plus bounded technical metrics.
    private static let maximumFileBytes = 100 * 96 * 1024
    init(directory: URL, detailed: Bool = false, sessionID: UUID = LLMDiagnostic.processSessionID) {
        self.directory = directory; self.detailed = detailed; self.sessionID = sessionID
    }
    func upsert(_ incoming: LLMDiagnostic, now: Date = .now) throws {
        guard incoming.startedOn >= clearedBefore else { return }
        var records = try read(now: now)
        var report = incoming.forStorage(detailed: detailed)
        report.sessionID = sessionID
        if let index = records.firstIndex(where: { $0.id == report.id }) {
            guard records[index].revision <= report.revision,
                  records[index].status == .running || report.status != .running else { return }
            for sample in records[index].metrics.memory where !report.metrics.memory.contains(sample) { report.metrics.memory.append(sample) }
            for sample in records[index].metrics.warnings where !report.metrics.warnings.contains(sample) { report.metrics.warnings.append(sample) }
            report.cancellationReason = report.cancellationReason ?? records[index].cancellationReason
            report.cancelRequestedOn = report.cancelRequestedOn ?? records[index].cancelRequestedOn
            report.metrics.memoryWarningCount = max(records[index].metrics.memoryWarningCount, report.metrics.memoryWarningCount)
            report.metrics.memory = Array(report.metrics.memory.suffix(24)); report.metrics.warnings = Array(report.metrics.warnings.prefix(8))
            records[index] = report
        } else { records.append(report) }
        try write(trim(records, now: now))
    }
    func summaries(now: Date = .now) throws -> [LLMDiagnosticSummary] {
        let records = try read(now: now)
        try write(records) // Prune expired records and recover interrupted attempts after restart.
        return records.map { .init(id: $0.id, startedOn: $0.startedOn, status: $0.status, errorCode: $0.errorCode, engine: $0.engine) }
    }
    func detail(_ id: UUID, now: Date = .now) throws -> LLMDiagnostic? { try read(now: now).first { $0.id == id } }
    func setDetailed(_ enabled: Bool, now: Date = .now) throws {
        detailed = enabled
        try write(read(now: now)) // Disabling also scrubs previously saved private payloads.
        if !enabled {
            let exports = directory.appendingPathComponent("Exports")
            if FileManager.default.fileExists(atPath: exports.path) { try FileManager.default.removeItem(at: exports) }
        }
    }
    func clear(now: Date = .now) throws {
        clearedBefore = now
        if FileManager.default.fileExists(atPath: file.path) { try FileManager.default.removeItem(at: file) }
        let exports = directory.appendingPathComponent("Exports")
        if FileManager.default.fileExists(atPath: exports.path) { try FileManager.default.removeItem(at: exports) }
    }
    func appendWarning(_ sample: LLMMemorySample, to id: UUID, now: Date = .now) throws {
        var records = try read(now: now)
        guard let index = records.firstIndex(where: { $0.id == id }) else { return }
        guard sample.at >= records[index].startedOn else { return }
        records[index].metrics.memoryWarningCount += 1
        if records[index].metrics.warnings.count < 8 { records[index].metrics.warnings.append(sample) }
        try write(records)
    }
    func appendMemory(_ sample: LLMMemorySample, to id: UUID, now: Date = .now) throws {
        var records = try read(now: now)
        guard let index = records.firstIndex(where: { $0.id == id }) else { return }
        if !records[index].metrics.memory.contains(sample) { records[index].metrics.memory.append(sample) }
        records[index].metrics.memory = Array(records[index].metrics.memory.suffix(24))
        try write(records)
    }
    func export(now: Date = .now) throws -> URL {
        let records = try read(now: now)
        let exports = directory.appendingPathComponent("Exports")
        if FileManager.default.fileExists(atPath: exports.path) { try FileManager.default.removeItem(at: exports) }
        try prepare(exports)
        let url = exports.appendingPathComponent("Nudge-diagnostics.jsonl")
        try protectedWrite(encode(records), to: url)
        return url
    }
    private func trim(_ records: [LLMDiagnostic], now: Date) -> [LLMDiagnostic] {
        Array(records.filter { $0.startedOn >= now.addingTimeInterval(-86400) && $0.startedOn >= clearedBefore }.sorted { $0.startedOn > $1.startedOn }.prefix(100))
    }
    private func read(now: Date) throws -> [LLMDiagnostic] {
        let exportFile = directory.appendingPathComponent("Exports/Nudge-diagnostics.jsonl")
        if FileManager.default.fileExists(atPath: exportFile.path),
           let date = try exportFile.resourceValues(forKeys: [.contentModificationDateKey]).contentModificationDate,
           date < now.addingTimeInterval(-86400) {
            try FileManager.default.removeItem(at: exportFile.deletingLastPathComponent())
        }
        guard FileManager.default.fileExists(atPath: file.path) else { return [] }
        let size = try file.resourceValues(forKeys: [.fileSizeKey]).fileSize ?? 0
        guard size <= Self.maximumFileBytes else { throw HistoryError.invalidFile }
        let data = try Data(contentsOf: file, options: .mappedIfSafe)
        let decoder = JSONDecoder(); decoder.dateDecodingStrategy = .millisecondsSince1970
        let records = try data.split(separator: 10).map { try decoder.decode(LLMDiagnostic.self, from: Data($0)) }.map { record in
            var report = record.forStorage(detailed: detailed)
            if report.status == .running, report.sessionID != sessionID {
                report.errorCode = "process_interrupted"; report.reason = report.errorCode
                report.finish(.cancelled); report.requestMS = nil; report.revision += 1
            }
            return report
        }
        return trim(records, now: now)
    }
    private func encode(_ reports: [LLMDiagnostic]) throws -> Data {
        let encoder = JSONEncoder(); encoder.outputFormatting = [.sortedKeys]; encoder.dateEncodingStrategy = .millisecondsSince1970
        var data = Data()
        for report in reports {
            var row = try encoder.encode(report)
            if row.count > 96 * 1024 {
                var technical = report.forStorage(detailed: false)
                technical.technicalReason = "private_payload_omitted_size_limit"; technical.reason = technical.technicalReason
                row = try encoder.encode(technical)
            }
            guard row.count <= 96 * 1024 else { throw HistoryError.invalidFile }
            data.append(row); data.append(10)
        }
        return data
    }
    private func write(_ reports: [LLMDiagnostic]) throws {
        try prepare(directory)
        try protectedWrite(encode(reports), to: file)
    }
    private func prepare(_ url: URL) throws {
        try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
        var directory = url
        var values = URLResourceValues(); values.isExcludedFromBackup = true
        try directory.setResourceValues(values)
#if os(iOS)
        try FileManager.default.setAttributes([.protectionKey: FileProtectionType.completeUntilFirstUserAuthentication], ofItemAtPath: url.path)
#endif
    }
    private func protectedWrite(_ data: Data, to url: URL) throws {
#if os(iOS)
        try data.write(to: url, options: [.atomic, .completeFileProtectionUntilFirstUserAuthentication])
#else
        try data.write(to: url, options: .atomic)
#endif
        var target = url; var values = URLResourceValues(); values.isExcludedFromBackup = true
        try target.setResourceValues(values)
    }
    enum HistoryError: LocalizedError {
        case invalidFile
        var errorDescription: String? { String(localized: "Diagnostic history could not be read. You can clear it in Settings.") }
    }
}

/// Last live report stays in memory; history receives ordered off-main writes, never awaited by inference.
@MainActor @Observable
final class LLMDiagnostics {
    static let shared = LLMDiagnostics(history: .live)
    private(set) var last: LLMDiagnostic?
    private(set) var historyError: String?
    private let history: LLMDiagnosticHistory?
    private var pending: Task<Void, Never>?
    private var nextRevision = 0
    private var clearedAt: TimeInterval = 0
    init(history: LLMDiagnosticHistory? = nil) {
        self.history = history
        enqueue { _ = try await $0.summaries() }
    }
    private func enqueue(_ operation: @escaping @Sendable (LLMDiagnosticHistory) async throws -> Void) {
        guard let history else { return }
        let previous = pending
        pending = Task { [weak self] in
            await previous?.value
            do { try await operation(history); self?.historyError = nil }
            catch { self?.historyError = String(localized: "Diagnostic history could not be saved or exported. Retry in Settings.") }
        }
    }
    func record(_ incoming: LLMDiagnostic) {
        guard incoming.startedAt >= clearedAt else { return }
        if last?.id == incoming.id, last?.status != .running, incoming.status == .running { return }
        var report = incoming
        nextRevision += 1; report.revision = nextRevision
        if report.startedAt >= (last?.startedAt ?? 0) {
            if last?.id == report.id, let last {
                report.cancellationReason = report.cancellationReason ?? last.cancellationReason
                report.cancelRequestedOn = report.cancelRequestedOn ?? last.cancelRequestedOn
                if last.metrics.memoryWarningCount > report.metrics.memoryWarningCount {
                    report.metrics.memoryWarningCount = last.metrics.memoryWarningCount; report.metrics.warnings = last.metrics.warnings
                }
                for sample in last.metrics.memory where !report.metrics.memory.contains(sample) { report.metrics.memory.append(sample) }
                report.metrics.memory = Array(report.metrics.memory.suffix(24))
                if last.metrics.modelRetained == false, last.metrics.memory.contains(where: { $0.phase == "after_unload" }) { report.metrics.modelRetained = false }
            }
            self.last = report
        }
        let snapshot = report
        enqueue { try await $0.upsert(snapshot) }
    }
    func clear() {
        clearedAt = ProcessInfo.processInfo.systemUptime; last = nil; historyError = nil
        let boundary = Date()
        enqueue { try await $0.clear(now: boundary) }
    }
    func memoryWarning(attemptID: UUID, sample: LLMMemorySample) {
        guard var report = last, report.id == attemptID, sample.at >= report.startedOn else {
            enqueue { try await $0.appendWarning(sample, to: attemptID) }
            return
        }
        report.metrics.memoryWarningCount += 1
        if report.metrics.warnings.count < 8 { report.metrics.warnings.append(sample) }
        record(report) // Warning is an observation, not an unconditional cancellation.
    }
    private func recordUnload(_ observation: LlamaRuntime.UnloadObservation) {
        guard let id = observation.attemptID else { return }
        if var report = last, report.id == id {
            report.metrics.memory.append(observation.memory); report.metrics.modelRetained = false
            record(report)
        } else { enqueue { try await $0.appendMemory(observation.memory, to: id) } }
    }
    func unloadModel() async { recordUnload(await LlamaRuntime.shared.unload()) }
    func handleMemoryWarning() {
        if let (id, sample) = LlamaRuntime.shared.control.warning() {
            memoryWarning(attemptID: id, sample: sample)
            Task {
                if let observation = await LlamaRuntime.shared.releaseAfterPressure(for: id) { recordUnload(observation) }
            }
        } else {
            let sample = LLMMemorySample.capture("warning_idle")
            Task {
                let observation = await LlamaRuntime.shared.unload()
                if let owner = observation.attemptID { memoryWarning(attemptID: owner, sample: sample) }
                recordUnload(observation)
            }
        }
    }
    func setDetailed(_ enabled: Bool) {
        UserDefaults.standard.set(enabled, forKey: LLMDiagnosticHistory.detailedKey)
        enqueue { try await $0.setDetailed(enabled) }
    }
    func flush() async { await pending?.value }
    func summaries() async throws -> [LLMDiagnosticSummary] { await flush(); return try await history?.summaries() ?? [] }
    func detail(_ id: UUID) async throws -> LLMDiagnostic? {
        if last?.id == id { return last }
        await flush(); return try await history?.detail(id)
    }
    func export() async throws -> URL? { await flush(); return try await history?.export() }
}
