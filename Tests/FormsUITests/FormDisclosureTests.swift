#if os(macOS)
import AppKit
import FormsUI
import SwiftUI
import XCTest

@MainActor
final class FormDisclosureTests: XCTestCase {
    func testDisclosureRespondsAcrossTheRow() async throws {
        let ready = expectation(description: "Form appears")
        let expanded = expectation(description: "Clicking beside Instructions expands the row")
        let collapsed = expectation(description: "Clicking the row padding collapses it")
        let form = GroupedForm {
            Section {
                FormDisclosure("Instructions") {
                    Text("Select these instructions").textSelection(.enabled)
                        .onAppear { expanded.fulfill() }
                        .onDisappear { collapsed.fulfill() }
                }
            }
        }
        .frame(width: 400, height: 160)
        .onAppear { ready.fulfill() }

        _ = NSApplication.shared
        let panel = NSPanel(
            contentRect: NSRect(x: -10_000, y: -10_000, width: 400, height: 160),
            styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false
        )
        panel.isReleasedWhenClosed = false
        panel.contentView = NSHostingView(rootView: form)
        defer { panel.close() }
        panel.orderBack(nil)
        await fulfillment(of: [ready], timeout: 2)
        panel.layoutIfNeeded()

        // The first row starts 16 points below the top of the form.
        try clickMiddle(of: panel, fromTop: 37)
        await fulfillment(of: [expanded], timeout: 2)
        try clickMiddle(of: panel, fromTop: 20)
        await fulfillment(of: [collapsed], timeout: 2)
    }

    private func clickMiddle(of panel: NSPanel, fromTop offset: CGFloat) throws {
        let bounds = try XCTUnwrap(panel.contentView).bounds
        let point = NSPoint(x: bounds.midX, y: bounds.height - offset)
        for type in [NSEvent.EventType.leftMouseDown, .leftMouseUp] {
            let event = try XCTUnwrap(NSEvent.mouseEvent(
                with: type, location: point, modifierFlags: [],
                timestamp: ProcessInfo.processInfo.systemUptime, windowNumber: panel.windowNumber,
                context: nil, eventNumber: 0, clickCount: 1, pressure: 0
            ))
            panel.sendEvent(event)
        }
    }
}
#endif
