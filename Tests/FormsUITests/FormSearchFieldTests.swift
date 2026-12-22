#if os(macOS)
import AppKit
import FormsUI
import SwiftUI
import XCTest

@MainActor
final class FormSearchFieldTests: XCTestCase {
    func testSearchFollowsTheCurrentBindingAndSupportsClearing() async throws {
        _ = NSApplication.shared
        let panel = NSPanel(
            contentRect: NSRect(x: -10_000, y: -10_000, width: 300, height: 60),
            styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false
        )
        panel.isReleasedWhenClosed = false
        defer { panel.close() }

        var first = "Audio"
        var second = "News"
        let host = NSHostingView(rootView: FormSearchField("Search", text: Binding(
            get: { first }, set: { first = $0 }
        )))
        panel.contentView = host
        panel.orderBack(nil)
        panel.layoutIfNeeded()
        let field = try XCTUnwrap(searchField(in: host))
        XCTAssertEqual(field.stringValue, "Audio")
        field.stringValue = "Voice"
        XCTAssertTrue(field.sendAction(field.action, to: field.target))
        XCTAssertEqual(first, "Voice")

        host.rootView = FormSearchField("Search articles", text: Binding(
            get: { second }, set: { second = $0 }
        ))
        panel.layoutIfNeeded()
        let updated = try XCTUnwrap(searchField(in: host))
        XCTAssertEqual(updated.stringValue, "News")
        XCTAssertEqual(updated.accessibilityLabel(), "Search articles")
        updated.stringValue = ""
        XCTAssertTrue(updated.sendAction(updated.action, to: updated.target))
        XCTAssertEqual(second, "")
        XCTAssertEqual(first, "Voice")
    }

    private func searchField(in view: NSView) -> NSSearchField? {
        if let field = view as? NSSearchField { return field }
        for child in view.subviews {
            if let field = searchField(in: child) { return field }
        }
        return nil
    }
}
#endif
