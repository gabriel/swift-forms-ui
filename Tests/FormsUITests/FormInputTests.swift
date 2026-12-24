#if os(macOS)
import AppKit
import FormsUI
import SwiftUI
import Testing

@MainActor
@Test func stackedRowPlacesContentBelowLabel() {
    func height(_ layout: FormRowLayout) -> CGFloat {
        let row = FormRow("Capacity", subtitle: "Available seats", layout: layout) {
            Color.clear.frame(width: 80, height: 40)
        }
        return NSHostingView(rootView: row.frame(width: 360)).fittingSize.height
    }

    #expect(height(.stacked) > height(.inline))
}

@MainActor
@Test func rendersEditableFieldsAndPickers() {
    let form = GroupedForm {
        Section("Fields") {
            FormTextField("Name", text: .constant("Garden"), prompt: Text("Required"))
            FormTextField("Price", value: .constant(35), format: .currency(code: "USD"))
            FormSecureField("Code", text: .constant("secret"))
            FormTextEditor("Notes", text: .constant("Line one\nLine two"))
        }
        Section("Options") {
            FormPicker("Length", selection: .constant(1), style: .segmented) {
                Text("Short").tag(1)
                Text("Long").tag(2)
            }
            FormStepper("Seats", value: .constant(8), in: 2...20, step: 2)
            FormSlider("Discount", value: .constant(0.25))
            FormSlider("Size", value: .constant(12), in: 8...24, step: 2, format: .number)
            FormDatePicker("Day", selection: .constant(.now), displayedComponents: .date)
            FormColorPicker("Color", selection: .constant(.blue), supportsOpacity: false)
        }
    }

    let view = NSHostingView(rootView: form.fixedSize(horizontal: false, vertical: true))
    view.frame.size.width = 400
    #expect(view.fittingSize.height >= 10 * 42)
}
#endif
