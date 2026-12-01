import Darwin
import SwiftUI

struct LocalModelSettingsSection: View {
    @State private var store = LocalModelStore.shared
    @State private var confirmDownload = false
    @State private var confirmRemoval = false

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
