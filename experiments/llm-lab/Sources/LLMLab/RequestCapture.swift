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
    func record(system: String, user: String, grammar: String, url: URL) throws {
        let request = GenerationRequest(system:system,user:user,grammar:grammar)
        last = request
        let encoder = JSONEncoder(); encoder.outputFormatting = [.prettyPrinted,.sortedKeys,.withoutEscapingSlashes]
        // Request artifacts are flushed before inference; a crash still leaves the
        // exact prompt/GBNF. No duplicate call may silently overwrite an attempt.
        try encoder.encode(request).write(to:url,options:.withoutOverwriting)
    }
}
