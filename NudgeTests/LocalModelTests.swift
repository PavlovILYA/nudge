import CryptoKit
import XCTest
@testable import Nudge

final class LocalModelTests: XCTestCase {
    func testValidationRejectsTruncationWrongHeaderAndTampering() throws {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: url) }
        let valid = Data("GGUFfixture weights".utf8)
        let digest = SHA256.hash(data: valid).map { String(format: "%02x", $0) }.joined()
        try valid.write(to: url)
        XCTAssertNoThrow(try LocalModelStore.validate(url: url, expectedSize: Int64(valid.count), sha256: digest))
        XCTAssertThrowsError(try LocalModelStore.validate(url: url, expectedSize: Int64(valid.count + 1), sha256: digest))

        var tampered = valid
        tampered[tampered.count - 1] ^= 1
        try tampered.write(to: url)
        XCTAssertThrowsError(try LocalModelStore.validate(url: url, expectedSize: Int64(valid.count), sha256: digest))

        let wrongHeader = Data("BAD!fixture weights".utf8)
        let wrongDigest = SHA256.hash(data: wrongHeader).map { String(format: "%02x", $0) }.joined()
        try wrongHeader.write(to: url)
        XCTAssertThrowsError(try LocalModelStore.validate(url: url, expectedSize: Int64(wrongHeader.count), sha256: wrongDigest))
    }

    func testCatalogPinsModelRevisionAndDigest() {
        let model = LocalModelConfiguration.selected
        XCTAssertEqual(model.expectedSize, 579_615_840)
        XCTAssertEqual(model.sha256.count, 64)
        XCTAssertTrue(model.downloadURL.absoluteString.contains("/resolve/f36b1ea49a332ede8fe5f389bbf5b3575ef71f48/"))
        XCTAssertEqual(model.downloadURL.lastPathComponent, model.filename)
    }
}
