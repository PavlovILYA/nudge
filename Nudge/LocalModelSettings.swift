import Darwin
import SwiftUI
import Observation

struct LocalModelSettingsSection: View {
    @State private var store = LocalModelStore.shared
    @State private var confirmDownload = false
    @State private var confirmRemoval = false
    @State private var diagnostics = LLMDiagnostics.shared
    @State private var confirmCopy = false
    @State private var confirmDetailed = false
    @AppStorage(LLMDiagnosticHistory.detailedKey) private var detailedLogging = false
    @State private var reportToCopy: LLMDiagnostic?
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
                Toggle("Save detailed diagnostics", isOn: Binding(get: { detailedLogging }, set: { enabled in
                    if enabled { confirmDetailed = true } else { diagnostics.setDetailed(false) }
                }))
                NavigationLink("Attempt history (24 hours)") { DiagnosticHistoryView() }
                if let error = diagnostics.historyError { Text(error).font(.footnote).foregroundStyle(.orange) }
                if let last = diagnostics.last {
                    Text(last.report(includeJSON: false)).font(.caption.monospaced()).textSelection(.enabled)
                    NavigationLink("Show last generated JSON") { DiagnosticJSONView(report: last) }.disabled(!last.isJSONCurrent)
                    Button("Copy diagnostic report") { reportToCopy = last; confirmCopy = true }
                    Button("Clear diagnostics", role: .destructive) { diagnostics.clear() }
                } else { Text("No interpretation diagnostics yet.").foregroundStyle(.secondary) }
                Text("Technical history stays on this device for 24 hours, up to 100 attempts. Source text and JSON are saved only with detailed diagnostics. Nothing is uploaded.")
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
        .confirmationDialog("Copy private diagnostics?", isPresented: $confirmCopy, titleVisibility: .visible) {
            Button("Copy report including JSON") { UIPasteboard.general.string = reportToCopy?.report(includeJSON: true) }
            Button("Cancel", role: .cancel) { }
        } message: { Text("The report includes the generated JSON and may contain private task text. Share it only with people you trust.") }
        .confirmationDialog("Save private diagnostic details?", isPresented: $confirmDetailed, titleVisibility: .visible) {
            Button("Enable detailed diagnostics") { diagnostics.setDetailed(true) }
            Button("Cancel", role: .cancel) { }
        } message: { Text("This saves source phrases and generated JSON on this device. They may contain private task text. Disabling the option removes saved private payloads. Nothing is uploaded automatically.") }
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

/// A push in Settings' existing navigation stack avoids presenting a sheet from a lazy Form section.
/// State captures a value snapshot even if a newer attempt finishes while this screen is visible.
struct DiagnosticJSONView: View {
    @State private var snapshot: LLMDiagnostic
    init(report: LLMDiagnostic) { _snapshot = State(initialValue: report) }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text(snapshot.id.uuidString).font(.caption).foregroundStyle(.secondary)
                Text(snapshot.json ?? "").font(.caption.monospaced()).textSelection(.enabled).frame(maxWidth: .infinity, alignment: .leading)
            }.padding()
        }
        .navigationTitle("Last generated JSON")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { ToolbarItem(placement: .primaryAction) { Button("Copy JSON") { UIPasteboard.general.string = snapshot.json } } }
    }
}


struct DiagnosticHistoryView: View {
    @State private var diagnostics = LLMDiagnostics.shared
    @State private var rows: [LLMDiagnosticSummary] = []
    @State private var error: String?
    @State private var confirmClear = false
    @State private var confirmExport = false
    @State private var exportURL: URL?
    @State private var exporting = false
    var body: some View {
        List {
            if let error { Text(error).foregroundStyle(.orange) }
            if rows.isEmpty { Text("No saved diagnostic attempts.").foregroundStyle(.secondary) }
            ForEach(rows) { row in
                NavigationLink { DiagnosticAttemptView(id: row.id) } label: {
                    VStack(alignment: .leading) {
                        Text(row.startedOn, format: .dateTime.month().day().hour().minute().second())
                        Text("\(row.engine) · \(row.status.title)").font(.caption)
                        if let code = row.errorCode { Text(code).font(.caption.monospaced()).foregroundStyle(.secondary) }
                    }
                }
            }
            Section {
                Button("Export history") { confirmExport = true }.disabled(exporting)
                if exporting { ProgressView() }
                if let exportURL { ShareLink("Share diagnostic export", item: exportURL) }
                Button("Clear diagnostic history", role: .destructive) { confirmClear = true }
            }
        }
        .navigationTitle("Diagnostic history")
        .task { await reload() }
        .refreshable { await reload() }
        .confirmationDialog("Export diagnostic history?", isPresented: $confirmExport, titleVisibility: .visible) {
            Button("Prepare export") {
                Task {
                    exporting = true
                    defer { exporting = false }
                    do { exportURL = try await diagnostics.export() }
                    catch { self.error = String(localized: "Diagnostic history could not be saved or exported. Retry in Settings.") }
                }
            }
            Button("Cancel", role: .cancel) { }
        } message: { Text("The export may contain private phrases and JSON if detailed logging was enabled. Review it before sharing. Nothing is sent until you choose a destination.") }
        .confirmationDialog("Clear diagnostic history?", isPresented: $confirmClear, titleVisibility: .visible) {
            Button("Clear diagnostic history", role: .destructive) {
                diagnostics.clear(); exportURL = nil
                Task { await reload() }
            }
            Button("Cancel", role: .cancel) { }
        }
    }
    private func reload() async {
        do { rows = try await diagnostics.summaries(); error = nil }
        catch { self.error = String(localized: "Diagnostic history could not be read. You can clear it in Settings.") }
    }
}

struct DiagnosticAttemptView: View {
    let id: UUID
    @State private var snapshot: LLMDiagnostic?
    @State private var error: String?
    @State private var confirmCopy = false
    var body: some View {
        Form {
            if let snapshot {
                Text(snapshot.report(includeJSON: false)).font(.caption.monospaced()).textSelection(.enabled)
                if snapshot.isJSONCurrent {
                    NavigationLink("Show last generated JSON") { DiagnosticJSONView(report: snapshot) }
                } else {
                    Text("Private payload was not saved for this attempt.").font(.footnote).foregroundStyle(.secondary)
                }
                Button("Copy diagnostic report") { confirmCopy = true }
            } else if let error { Text(error).foregroundStyle(.orange) }
            else { ProgressView() }
        }
        .navigationTitle("Diagnostic attempt")
        .task {
            guard snapshot == nil else { return }
            do {
                snapshot = try await LLMDiagnostics.shared.detail(id)
                if snapshot == nil { error = String(localized: "This diagnostic attempt has expired or was cleared.") }
            } catch { self.error = String(localized: "Diagnostic history could not be read. You can clear it in Settings.") }
        }
        .confirmationDialog("Copy private diagnostics?", isPresented: $confirmCopy, titleVisibility: .visible) {
            Button("Copy report including JSON") { UIPasteboard.general.string = snapshot?.report(includeJSON: true) }
            Button("Cancel", role: .cancel) { }
        } message: { Text("The report includes the generated JSON and may contain private task text. Share it only with people you trust.") }
    }
}
