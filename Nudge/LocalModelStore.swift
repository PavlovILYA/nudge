import CryptoKit
import Foundation
import Observation
import Darwin

struct LocalModelConfiguration: Sendable {
    let id: String
    let title: String
    let revision: String
    let filename: String
    let expectedSize: Int64
    let sha256: String

    static let selected = LocalModelConfiguration(
        id: "qwen35-08b-q4km",
        title: "Qwen3.5 0.8B Q4_K_M",
        revision: "f36b1ea49a332ede8fe5f389bbf5b3575ef71f48",
        filename: "Qwen_Qwen3.5-0.8B-Q4_K_M.gguf",
        expectedSize: 579_615_840,
        sha256: "fb044e93939a70469c905781334f5de1e6c8b608ced6cbc8c9249bd4127d9526"
    )

    static let catalog = [selected]

    var downloadURL: URL {
        URL(string: "https://huggingface.co/bartowski/Qwen_Qwen3.5-0.8B-GGUF/resolve/\(revision)/\(filename)")!
    }
}

@MainActor @Observable
final class LocalModelStore {
    enum State: Equatable {
        case notInstalled, checking, downloading(Double), ready, removing, failed(String)
    }

    static let shared = LocalModelStore()
    let configuration = LocalModelConfiguration.selected
    private(set) var state: State = .checking
    var installedURL: URL? { state == .ready ? modelURL : nil }

    @ObservationIgnored private var generation = UUID()
    @ObservationIgnored private var session: URLSession?
    @ObservationIgnored private var download: URLSessionDownloadTask?
    @ObservationIgnored private var work: Task<Void, Never>?
    @ObservationIgnored private var validation: Task<Void, Error>?
    @ObservationIgnored private var stagedURL: URL?
    @ObservationIgnored private let directory: URL
    private var modelURL: URL { directory.appendingPathComponent(configuration.filename) }

    private init() {
        directory = URL.applicationSupportDirectory.appendingPathComponent("NudgeModels", isDirectory: true)
        work = Task { await checkInstalled() }
    }

    private func prepareDirectory() throws {
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        var location = directory
        var values = URLResourceValues()
        values.isExcludedFromBackup = true
        try location.setResourceValues(values)
    }

    private func checkInstalled() async {
        let token = generation
        do {
            try prepareDirectory()
            for file in try FileManager.default.contentsOfDirectory(at: directory, includingPropertiesForKeys: nil)
            where file.pathExtension == "partial" {
                try? FileManager.default.removeItem(at: file)
            }
            guard FileManager.default.fileExists(atPath: modelURL.path) else {
                state = .notInstalled
                return
            }
            try await validateInBackground(modelURL)
            guard generation == token else { return }
            state = .ready
        } catch {
            guard generation == token else { return }
            state = .failed(String(localized: "The installed model could not be verified. Delete it and download it again."))
        }
    }

    /// Called only after the user confirms the download in Settings.
    func install() {
        switch state {
        case .notInstalled, .failed: break
        default: return
        }
        generation = UUID()
        let token = generation
        do {
            try prepareDirectory()
            let resources = try directory.resourceValues(forKeys: [.volumeAvailableCapacityForImportantUsageKey])
            // Allow room for staging and filesystem overhead before starting a large download.
            if let available = resources.volumeAvailableCapacityForImportantUsage,
               available < configuration.expectedSize + 100_000_000 {
                throw ModelFileError.insufficientSpace
            }
            let stage = directory.appendingPathComponent("\(token.uuidString).partial")
            stagedURL = stage
            let delegate = ModelDownloadDelegate(
                stagingURL: stage,
                expectedSize: configuration.expectedSize,
                progress: { progress in
                    Task { @MainActor [weak self] in
                        guard let self, self.generation == token,
                              case .downloading = self.state else { return }
                        self.state = .downloading(progress)
                    }
                },
                completion: { result in
                    Task { @MainActor [weak self] in
                        guard let self, self.generation == token else {
                            if case .success(let url) = result { try? FileManager.default.removeItem(at: url) }
                            return
                        }
                        self.received(result, token: token)
                    }
                }
            )
            let config = URLSessionConfiguration.ephemeral
            config.timeoutIntervalForRequest = 120
            let session = URLSession(configuration: config, delegate: delegate, delegateQueue: nil)
            self.session = session
            let task = session.downloadTask(with: configuration.downloadURL)
            download = task
            state = .downloading(0)
            task.resume()
        } catch { state = .failed(error.localizedDescription) }
    }

    private func received(_ result: Result<URL, ModelFileError>, token: UUID) {
        session?.finishTasksAndInvalidate()
        session = nil
        download = nil
        switch result {
        case .failure(let error):
            cleanStage()
            state = .failed(error.localizedDescription)
        case .success(let url):
            state = .checking
            work = Task {
                do {
                    try await validateInBackground(url)
                    guard generation == token, !Task.isCancelled else { return }
                    // Same-volume POSIX rename atomically replaces a corrupt previous installation.
                    guard rename(url.path, modelURL.path) == 0 else { throw ModelFileError.storage }
                    stagedURL = nil
                    state = .ready
                } catch {
                    guard generation == token else { return }
                    cleanStage()
                    state = .failed(error.localizedDescription)
                }
            }
        }
    }

    func cancel() {
        guard case .downloading = state else { return }
        generation = UUID()
        download?.cancel()
        session?.invalidateAndCancel()
        download = nil
        session = nil
        cleanStage()
        state = .notInstalled
    }

    func remove() async {
        switch state {
        case .ready, .failed: break
        default: return
        }
        generation = UUID()
        work?.cancel()
        validation?.cancel()
        state = .removing
        do {
            // Hide the pathname before awaiting the actor. Queued requests with an
            // old URL cannot reload between unload() and deletion; existing mappings
            // remain valid until native inference releases them.
            if FileManager.default.fileExists(atPath: modelURL.path) {
                let quarantine = directory.appendingPathComponent("\(UUID().uuidString).partial")
                try FileManager.default.moveItem(at: modelURL, to: quarantine)
                stagedURL = quarantine
            }
            await LlamaRuntime.shared.unload()
            if let stagedURL { try FileManager.default.removeItem(at: stagedURL); self.stagedURL = nil }
            state = .notInstalled
        } catch { state = .failed(String(localized: "The model could not be deleted. Try again.")) }
    }

    private func cleanStage() {
        if let stagedURL { try? FileManager.default.removeItem(at: stagedURL) }
        stagedURL = nil
    }

    private func validateInBackground(_ url: URL) async throws {
        let configuration = configuration
        let task = Task.detached(priority: .utility) {
            try Self.validate(url: url, expectedSize: configuration.expectedSize, sha256: configuration.sha256)
        }
        validation = task
        try await task.value
        validation = nil
    }

    nonisolated static func validate(url: URL, expectedSize: Int64, sha256: String) throws {
        let file = try FileHandle(forReadingFrom: url)
        defer { try? file.close() }
        guard try file.seekToEnd() == UInt64(expectedSize) else { throw ModelFileError.invalidSize }
        try file.seek(toOffset: 0)
        guard try file.read(upToCount: 4) == Data("GGUF".utf8) else { throw ModelFileError.invalidModel }
        try file.seek(toOffset: 0)
        var hash = SHA256()
        while let chunk = try file.read(upToCount: 1_048_576), !chunk.isEmpty {
            try Task.checkCancellation()
            hash.update(data: chunk)
        }
        let digest = hash.finalize().map { String(format: "%02x", $0) }.joined()
        guard digest == sha256 else { throw ModelFileError.invalidModel }
    }
}

private enum ModelFileError: Error, LocalizedError, Sendable {
    case insufficientSpace, invalidSize, invalidModel, storage, download

    var errorDescription: String? {
        switch self {
        case .insufficientSpace: String(localized: "Not enough free storage to download the model.")
        case .invalidSize: String(localized: "The model download has an unexpected size. Try again.")
        case .invalidModel: String(localized: "Model verification failed. Try downloading it again.")
        case .storage: String(localized: "The model could not be saved. Check free storage and try again.")
        case .download: String(localized: "The model download failed. Check your connection and try again.")
        }
    }
}

/// URLSession retains its delegate until invalidation; callbacks capture the store weakly.
private final class ModelDownloadDelegate: NSObject, URLSessionDownloadDelegate, Sendable {
    let stagingURL: URL
    let expectedSize: Int64
    let progress: @Sendable (Double) -> Void
    let completion: @Sendable (Result<URL, ModelFileError>) -> Void

    init(stagingURL: URL, expectedSize: Int64,
         progress: @escaping @Sendable (Double) -> Void,
         completion: @escaping @Sendable (Result<URL, ModelFileError>) -> Void) {
        self.stagingURL = stagingURL
        self.expectedSize = expectedSize
        self.progress = progress
        self.completion = completion
    }

    func urlSession(_ session: URLSession, downloadTask: URLSessionDownloadTask,
                    didWriteData bytesWritten: Int64, totalBytesWritten: Int64,
                    totalBytesExpectedToWrite: Int64) {
        progress(min(1, Double(totalBytesWritten) / Double(expectedSize)))
    }

    func urlSession(_ session: URLSession, downloadTask: URLSessionDownloadTask,
                    didFinishDownloadingTo location: URL) {
        guard let response = downloadTask.response as? HTTPURLResponse, response.statusCode == 200 else {
            completion(.failure(.download))
            return
        }
        guard response.expectedContentLength == -1 || response.expectedContentLength == expectedSize else {
            completion(.failure(.invalidSize))
            return
        }
        do {
            // The URLSession temporary file disappears after this callback returns.
            try FileManager.default.moveItem(at: location, to: stagingURL)
            completion(.success(stagingURL))
        } catch { completion(.failure(.storage)) }
    }

    func urlSession(_ session: URLSession, task: URLSessionTask, didCompleteWithError error: (any Error)?) {
        if error != nil { completion(.failure(.download)) }
    }
}
