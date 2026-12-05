import Foundation
import CryptoKit

struct RuntimePin: Decodable {
    let commit: String
    let modelSHA256: String
    let modelRevision: String
    let modelFile: String
}
struct ModelPin: Decodable {
    let id: String
    let file: String
    let revision: String
    let sha256: String
    let url: String
    let size: Int64
}
struct ModelCatalog: Decodable { let schemaVersion: Int; let models: [ModelPin] }
func selectedPin(_ id: String?, root: URL, runtime: RuntimePin) throws -> RuntimePin {
    guard let id else { return runtime }
    let catalog = try JSONDecoder().decode(ModelCatalog.self,from:Data(contentsOf:root.appendingPathComponent("models.lock.json")))
    guard catalog.schemaVersion == 1, let model = catalog.models.first(where: { $0.id == id }),
          model.sha256.count == 64, model.size > 0 else { throw LabError("Unknown pinned model: " + id) }
    return RuntimePin(commit:runtime.commit,modelSHA256:model.sha256,modelRevision:model.revision,modelFile:model.file)
}
actor DiagnosticCapture {
    var last: LLMDiagnostic?
    var nativeCompleted = false
    func generated() { nativeCompleted = true }
    func record(_ report: LLMDiagnostic) { last = report }
}
func verifyModel(_ url: URL, expectedSHA: String) throws {
    guard FileManager.default.fileExists(atPath:url.path) else { throw LabError("GGUF missing: \(url.path). Supply --model; fixture mode needs no model. No automatic download is performed.") }
    let handle = try FileHandle(forReadingFrom:url); defer { try? handle.close() }
    var hash = SHA256()
    // Bound Foundation autoreleased read buffers on long-lived async CLI threads.
    while try autoreleasepool(invoking: { () throws -> Bool in
        guard let data = try handle.read(upToCount:4*1024*1024), !data.isEmpty else { return false }
        hash.update(data:data); return true
    }) { }
    let actual = hash.finalize().map { String(format:"%02x",$0) }.joined()
    guard actual == expectedSHA else { throw LabError("GGUF checksum mismatch; refusing native inference (got \(actual))") }
}
func nativeGeneration(model: URL, system: String, user: String, grammar: String, id: UUID) async throws -> LLMGeneration {
#if LLM_LAB_NATIVE
    return try await LlamaRuntime.shared.generateResult(modelURL:model,system:system,user:user,grammar:grammar,sampling:.greedy,attemptID:id)
#else
    throw LabError("This fixture binary cannot run native inference. Use ./lab test --mode native")
#endif
}
func unloadNative() async {
#if LLM_LAB_NATIVE
    await LlamaRuntime.shared.unload()
#endif
}
