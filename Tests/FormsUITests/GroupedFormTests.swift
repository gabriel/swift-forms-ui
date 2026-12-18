#if os(macOS)
import AppKit
import FormsUI
import SwiftUI
import Testing

@MainActor
@Test func rendersGroupedFormWithoutSettings() {
    let form = GroupedForm {
        Section {
            FormRow("Submit") {
                FormShortcut(["⌘", "↩"], accessibilityLabel: "Command Return")
            }
            FormPicker("Delivery", selection: .constant(1)) {
                Text("Standard").tag(1)
                Text("Express").tag(2)
            }
            FormToggle("Gift wrap", subtitle: "Include a card", isOn: .constant(true))
        } header: {
            Text("Order")
        } footer: {
            Text("Review before submitting.")
        }
    }
    let view = NSHostingView(rootView: form.fixedSize(horizontal: false, vertical: true))
    view.frame.size.width = 400
    #expect(view.fittingSize.height >= 3 * 42)
}
#endif
