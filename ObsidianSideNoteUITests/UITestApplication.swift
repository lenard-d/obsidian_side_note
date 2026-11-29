import XCTest

/// The app under UI test and its settings domain.
///
/// Debug builds use their own bundle ID, so tests save and restore that app's
/// settings and never touch the settings of the installed release app.
enum UITestApplication {
    private final class BundleMarker {}

    /// `OSN_UI_APP_PATH`, or the app built next to this test bundle.
    static var url: URL {
        if let path = ProcessInfo.processInfo.environment["OSN_UI_APP_PATH"] {
            return URL(fileURLWithPath: path)
        }

        // <Products>/ObsidianSideNoteUITests-Runner.app/Contents/PlugIns/ObsidianSideNoteUITests.xctest
        return Bundle(for: BundleMarker.self).bundleURL
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appendingPathComponent("ObsidianSideNote.app")
    }

    static func bundleIdentifier() throws -> String {
        try XCTUnwrap(Bundle(url: url)?.bundleIdentifier, "No app bundle at \(url.path)")
    }

    static func make() -> XCUIApplication {
        let app = XCUIApplication(url: url)
        app.launchArguments.append("--uitesting")
        return app
    }
}
