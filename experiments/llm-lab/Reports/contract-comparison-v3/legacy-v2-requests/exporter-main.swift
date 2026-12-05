import Foundation
import CryptoKit

private struct ReconstructedRequest: Encodable {
    let system: String
    let user: String
    let grammar: String
}
private struct RequestRecord: Encodable {
    let contract: String
    let caseID: String
    let path: String
    let systemSHA256: String
    let userSHA256: String
    let grammarSHA256: String
    let fileSHA256: String
}
private func sha256(_ data: Data) -> String {
    SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
}
@main struct LegacyRequestExporter {
    static func main() async {
        do {
            let env = ProcessInfo.processInfo.environment
            guard let rootPath = env["LLM_LAB_ROOT"], let outputPath = env["LLM_LAB_REPLAY_OUTPUT"] else {
                throw LabError("Missing explicit replay paths")
            }
            let root = URL(fileURLWithPath: rootPath), output = URL(fileURLWithPath: outputPath)
            let decoder = JSONDecoder()
            let dataset = try decoder.decode(Dataset.self, from: Data(contentsOf: root.appendingPathComponent("Datasets/regression.json")))
            let smoke = try decoder.decode(SmokeSuite.self, from: Data(contentsOf: root.appendingPathComponent("Datasets/smoke.json")))
            guard smoke.caseIDs.count == 8 else { throw LabError("Expected old eight smoke cases") }
            let encoder = JSONEncoder(); encoder.outputFormatting = [.sortedKeys]
            let fileEncoder = JSONEncoder(); fileEncoder.outputFormatting = [.sortedKeys, .prettyPrinted, .withoutEscapingSlashes]
            var records: [RequestRecord] = []
            for name in ["flat", "typed", "spans"] {
                let contract = try labContract(name)
                let directory = output.appendingPathComponent(name)
                try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
                for id in smoke.caseIDs {
                    guard let item = dataset.cases.first(where: { $0.id == id }) else { throw LabError("Missing smoke case " + id) }
                    let context = try item.context()
                    let source = RuleBasedInterpreter.normalizedTranscript(item.text)
                    let input = ["now": context.now.ISO8601Format(), "timeZone": context.timeZone.identifier, "locale": context.locale.identifier, "text": source]
                    let user = String(decoding: try encoder.encode(input), as: UTF8.self)
                    let request = ReconstructedRequest(system: contract.system, user: user,
                        grammar: try await contract.grammar(source: source, context: context))
                    var data = try fileEncoder.encode(request); data.append(10)
                    let path = name + "/" + id + ".json"
                    try data.write(to: output.appendingPathComponent(path))
                    records.append(RequestRecord(contract: name, caseID: id, path: path,
                        systemSHA256: sha256(Data(request.system.utf8)), userSHA256: sha256(Data(user.utf8)),
                        grammarSHA256: sha256(Data(request.grammar.utf8)), fileSHA256: sha256(data)))
                }
            }
            var index = try fileEncoder.encode(records); index.append(10)
            try index.write(to: output.appendingPathComponent("request-hashes.json"))
            print("Reconstructed \(records.count) historical request strings; no inference or model loaded")
        } catch {
            FileHandle.standardError.write(Data("Replay exporter: \(error)\n".utf8)); exit(2)
        }
    }
}
