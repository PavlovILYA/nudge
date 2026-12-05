import Foundation
import CryptoKit

func sha256(_ text: String) -> String {
    SHA256.hash(data:Data(text.utf8)).map { String(format:"%02x",$0) }.joined()
}
struct GenerationRequest: Encodable, Sendable {
    let system: String
    let user: String
    let grammar: String
}
actor RequestCapture {
    var nativeStarted = false
    func started() { nativeStarted = true }
    var last: GenerationRequest?
    func record(system: String, user: String, grammar: String, url: URL, compact: Bool = false, caseID: String? = nil) throws {
        let request = GenerationRequest(system:system,user:user,grammar:grammar)
        last = request
        let encoder = JSONEncoder(); encoder.outputFormatting = [.prettyPrinted,.sortedKeys,.withoutEscapingSlashes]
        // Request artifacts are flushed before inference; a crash still leaves the
        // exact prompt/GBNF. No duplicate call may silently overwrite an attempt.
        if compact {
            let shared = url.deletingLastPathComponent().appendingPathComponent("shared")
            try FileManager.default.createDirectory(at:shared,withIntermediateDirectories:true)
            for text in [system,grammar] {
                let file = shared.appendingPathComponent(sha256(text) + ".txt")
                if FileManager.default.fileExists(atPath:file.path) {
                    guard try String(contentsOf:file,encoding:.utf8) == text else { throw LabError("Artifact hash collision") }
                } else { try Data(text.utf8).write(to:file,options:.withoutOverwriting) }
            }
            let row = ["testID":caseID ?? "unknown","systemHash":sha256(system),"grammarHash":sha256(grammar),"user":user]
            if !FileManager.default.fileExists(atPath:url.path) { _ = FileManager.default.createFile(atPath:url.path,contents:nil) }
            let stream = try FileHandle(forWritingTo:url);defer { try? stream.close() }
            try stream.seekToEnd();try stream.write(contentsOf:JSONSerialization.data(withJSONObject:row,options:.sortedKeys));try stream.write(contentsOf:Data([10]));try stream.synchronize()
        } else { try encoder.encode(request).write(to:url,options:.withoutOverwriting) }
    }
}
