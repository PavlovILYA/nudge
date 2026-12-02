import Darwin
import SwiftUI
import Observation

struct LocalModelSettingsSection: View {
    @State private var store = LocalModelStore.shared
    @State private var confirmDownload = false
    @State private var confirmRemoval = false
    @State private var diagnostics = LLMDiagnostics.shared
    @State private var showJSON = false
    @State private var confirmCopy = false
    @AppStorage(LLMSampling.preferenceKey) private var sampling: LLMSampling = .greedy

    var body: some View {
        Section {
            LabeledContent("Model", value: store.configuration.title)
            LabeledContent("Download size", value: ByteCountFormatter.string(fromByteCount: store.configuration.expectedSize, countStyle: .decimal))
            LabeledContent("Device", value: deviceName)
            LabeledContent("Memory", value: ByteCountFormatter.string(fromByteCount: Int64(ProcessInfo.processInfo.physicalMemory), countStyle: .memory))
            Text("Recommended model for iPhone 13. Speed and memory usage require testing on the device.")
                .font(.footnote).foregroundStyle(.secondary)
            switch store.state {
            case .notInstalled:
                Button("Download model") { confirmDownload = true }
            case .downloading(let progress):
                ProgressView(value: progress) {
                    Text("Downloading model…")
                } currentValueLabel: {
                    Text(progress, format: .percent.precision(.fractionLength(0)))
                }
                Button("Cancel download", role: .cancel) { store.cancel() }
            case .checking:
                ProgressView("Verifying model…")
            case .removing:
                ProgressView("Waiting for the model to stop and deleting it…")
            case .ready:
                Label("Model is ready for offline use", systemImage: "checkmark.circle")
                Button("Delete model", role: .destructive) { confirmRemoval = true }
            case .failed(let message):
                Text(message).font(.footnote).foregroundStyle(.red)
                Button("Retry download") { confirmDownload = true }
                Button("Delete model", role: .destructive) { confirmRemoval = true }
            }
            DisclosureGroup("Developer diagnostics") {
                Picker("Generation mode", selection: $sampling) {
                    Text("Deterministic (greedy)").tag(LLMSampling.greedy)
                    Text("Temperature 0.6 (comparison)").tag(LLMSampling.temperature06)
                }
                Text("Compare the same request in both modes. Keep the prompt and all other settings unchanged.")
                    .font(.footnote).foregroundStyle(.secondary)
                if let last = diagnostics.last {
                    Text(last.report(includeJSON: false)).font(.caption.monospaced()).textSelection(.enabled)
                    Button("Show last generated JSON") { showJSON = true }.disabled(last.json == nil)
                    Button("Copy diagnostic report") { confirmCopy = true }
                    Button("Clear diagnostics", role: .destructive) { diagnostics.clear() }
                } else { Text("No interpretation diagnostics yet.").foregroundStyle(.secondary) }
                Text("Diagnostics stay in memory and are not uploaded or saved. The copied report may contain private task text.")
                    .font(.footnote).foregroundStyle(.secondary)
            }
            Link("Model source and Apache 2.0 license", destination: URL(string: "https://huggingface.co/bartowski/Qwen_Qwen3.5-0.8B-GGUF/tree/\(store.configuration.revision)")!)
                .font(.footnote)
        } header: {
            Text("Offline language model")
        } footer: {
            Text("Downloading uses your internet connection and may use mobile data. The verified model stays on this device and is excluded from backups. Reminder text is processed on this device.")
        }
        .confirmationDialog("Download the offline model?", isPresented: $confirmDownload, titleVisibility: .visible) {
            Button("Download 580 MB") { store.install() }
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("This downloads 580 MB from Hugging Face using your current internet connection, including mobile data. Allow at least 680 MB of free storage.")
        }
        .sheet(isPresented: $showJSON) {
            NavigationStack {
                ScrollView { Text(diagnostics.last?.json ?? "").font(.caption.monospaced()).textSelection(.enabled).padding() }
                    .navigationTitle("Last generated JSON")
                    .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Done") { showJSON = false } } }
            }
        }
        .confirmationDialog("Copy private diagnostics?", isPresented: $confirmCopy, titleVisibility: .visible) {
            Button("Copy report including JSON") { UIPasteboard.general.string = diagnostics.last?.report(includeJSON: true) }
            Button("Cancel", role: .cancel) { }
        } message: { Text("The report includes the generated JSON and may contain private task text. Share it only with people you trust.") }
        .confirmationDialog("Delete the offline model?", isPresented: $confirmRemoval, titleVisibility: .visible) {
            Button("Delete model", role: .destructive) { Task { await store.remove() } }
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("The model will stop before its file is deleted. You can download it again later.")
        }
    }

    private var deviceName: String {
        var system = utsname()
        guard uname(&system) == 0 else { return String(localized: "Unknown device") }
        let identifier = withUnsafeBytes(of: &system.machine) { bytes in
            String(decoding: bytes.prefix { $0 != 0 }, as: UTF8.self)
        }
        switch identifier {
        case "iPhone13,1": return "iPhone 12 mini"
        case "iPhone13,2": return "iPhone 12"
        case "iPhone13,3": return "iPhone 12 Pro"
        case "iPhone13,4": return "iPhone 12 Pro Max"
        case "iPhone14,5": return "iPhone 13"
        default: return identifier
        }
    }
}

/// Only one report, never persisted. Monotonic request ordering rejects late cancelled replies.
@MainActor @Observable
final class LLMDiagnostics {
    static let shared = LLMDiagnostics()
    private(set) var last: LLMDiagnostic?
    private var clearedAt: TimeInterval = 0
    func record(_ report: LLMDiagnostic) {
        guard report.startedAt >= clearedAt, report.startedAt >= (last?.startedAt ?? 0) else { return }
        last = report
    }
    func clear() { clearedAt = ProcessInfo.processInfo.systemUptime; last = nil }
    func memoryWarning() {
        var report = LLMDiagnostic()
        report.stage = .generation; report.errorCode = "ios_memory_warning"; report.reason = "iOS reported memory pressure; interpretation cancelled."
        last = report
    }
}
