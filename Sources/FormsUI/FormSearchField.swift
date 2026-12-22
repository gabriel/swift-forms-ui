import SwiftUI
#if os(macOS)
import AppKit
#else
import UIKit
#endif

/// An inline search field for forms whose host owns the toolbar and filtering.
@MainActor
public struct FormSearchField {
    private let prompt: String
    @Binding private var text: String

    public init(_ prompt: String, text: Binding<String>) {
        self.prompt = prompt
        _text = text
    }

    public func makeCoordinator() -> Coordinator {
        Coordinator(text: $text)
    }

    @MainActor
    public final class Coordinator: NSObject {
        fileprivate var text: Binding<String>

        fileprivate init(text: Binding<String>) {
            self.text = text
        }

        #if os(macOS)
        @objc fileprivate func search(_ sender: NSSearchField) {
            text.wrappedValue = sender.stringValue
        }
        #else
        @objc fileprivate func search(_ sender: UISearchTextField) {
            text.wrappedValue = sender.text ?? ""
        }

        @objc fileprivate func finish(_ sender: UISearchTextField) {
            sender.resignFirstResponder()
        }
        #endif
    }
}

#if os(macOS)
extension FormSearchField: NSViewRepresentable {
    public func makeNSView(context: Context) -> NSSearchField {
        let field = NSSearchField()
        field.sendsSearchStringImmediately = true
        field.target = context.coordinator
        field.action = #selector(Coordinator.search(_:))
        field.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        return field
    }

    public func updateNSView(_ field: NSSearchField, context: Context) {
        context.coordinator.text = $text
        field.isEnabled = context.environment.isEnabled
        field.placeholderString = prompt
        field.setAccessibilityLabel(prompt)
        if field.stringValue != text { field.stringValue = text }
    }
}
#else
extension FormSearchField: UIViewRepresentable {
    public func makeUIView(context: Context) -> UISearchTextField {
        let field = UISearchTextField()
        field.clearButtonMode = .whileEditing
        field.returnKeyType = .search
        field.autocapitalizationType = .none
        field.autocorrectionType = .no
        field.adjustsFontForContentSizeCategory = true
        field.font = .preferredFont(forTextStyle: .body)
        field.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        field.addTarget(context.coordinator, action: #selector(Coordinator.search(_:)), for: .editingChanged)
        field.addTarget(context.coordinator, action: #selector(Coordinator.finish(_:)), for: .editingDidEndOnExit)
        return field
    }

    public func updateUIView(_ field: UISearchTextField, context: Context) {
        context.coordinator.text = $text
        field.isEnabled = context.environment.isEnabled
        field.placeholder = prompt
        field.accessibilityLabel = prompt
        if field.text != text { field.text = text }
    }
}
#endif
