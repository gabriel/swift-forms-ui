import SwiftUI

/// An editable string or a value parsed and displayed using a format style.
public struct FormTextField: View {
    private let title: LocalizedStringKey
    private let subtitle: LocalizedStringKey?
    private let field: TextField<Text>

    public init(
        _ title: LocalizedStringKey, subtitle: LocalizedStringKey? = nil,
        text: Binding<String>, prompt: Text? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        field = TextField(title, text: text, prompt: prompt)
    }

    public init<Format: ParseableFormatStyle>(
        _ title: LocalizedStringKey, subtitle: LocalizedStringKey? = nil,
        value: Binding<Format.FormatInput>, format: Format, prompt: Text? = nil
    ) where Format.FormatOutput == String {
        self.title = title
        self.subtitle = subtitle
        field = TextField(title, value: value, format: format, prompt: prompt)
    }

    public var body: some View {
        FormRow(title, subtitle: subtitle) {
            field.labelsHidden().multilineTextAlignment(.trailing).accessibilityLabel(Text(title))
        }
    }
}

/// A masked, single-line input.
public struct FormSecureField: View {
    private let title: LocalizedStringKey
    private let subtitle: LocalizedStringKey?
    private let field: SecureField<Text>

    public init(
        _ title: LocalizedStringKey, subtitle: LocalizedStringKey? = nil,
        text: Binding<String>, prompt: Text? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        field = SecureField(title, text: text, prompt: prompt)
    }

    public var body: some View {
        FormRow(title, subtitle: subtitle) {
            field.labelsHidden().multilineTextAlignment(.trailing).accessibilityLabel(Text(title))
        }
    }
}

/// A full-width, multiline editor below its label.
public struct FormTextEditor: View {
    private let title: LocalizedStringKey
    private let subtitle: LocalizedStringKey?
    @Binding private var text: String
    @ScaledMetric private var minimumHeight: CGFloat = 72

    public init(_ title: LocalizedStringKey, subtitle: LocalizedStringKey? = nil, text: Binding<String>) {
        self.title = title
        self.subtitle = subtitle
        _text = text
    }

    public var body: some View {
        FormRow(title, subtitle: subtitle, layout: .stacked) {
            TextEditor(text: $text)
                .font(.body)
                .frame(minHeight: minimumHeight)
                .accessibilityLabel(Text(title))
        }
    }
}
