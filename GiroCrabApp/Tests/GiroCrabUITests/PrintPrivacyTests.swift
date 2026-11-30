import XCTest
@testable import GiroCrabUI

// test: serial-defaults
@MainActor
final class PrintPrivacyTests: XCTestCase {
    /// `PrintSheet.print()` is gated by `exportAllowed`; with privacy mode on it must be false,
    /// so the print panel (and its "Save as PDF") is never reached.
    func testPrivacyModeBlocksPrintAndExport() {
        let model = AppModel(options: LaunchOptions(arguments: ["--demo-seed"], environment: [:]))
        let previous = AppDefaults.store.object(forKey: PrivacyMode.enabledKey)
        AppDefaults.store.set(true, forKey: PrivacyMode.enabledKey)
        defer {
            if let previous {
                AppDefaults.store.set(previous, forKey: PrivacyMode.enabledKey)
            } else {
                AppDefaults.store.removeObject(forKey: PrivacyMode.enabledKey)
            }
        }
        XCTAssertFalse(model.exportAllowed)
    }
}
