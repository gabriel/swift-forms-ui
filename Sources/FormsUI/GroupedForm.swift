import SwiftUI

/// Position of a row's content relative to its label.
public enum FormRowLayout: Sendable {
    case inline
    case stacked

    #if os(macOS)
    static let horizontalInset: CGFloat = 10
    static let verticalInset: CGFloat = 9
    static let minimumHeight: CGFloat = 42
    #endif
}

/// Grouped form sections with native controls and subtle group fills.
public struct GroupedForm<Content: View>: View {
    @Environment(\.pixelLength) private var pixelLength
    private let content: Content

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        #if os(iOS)
        Form { content }
            .formStyle(.grouped)
        #else
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                ForEach(sections: content) { section in
                    if !section.content.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            sectionHeader(section)
                            sectionRows(section)
                            sectionFooter(section)
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
        }
        .contentMargins(.trailing, -3, for: .scrollIndicators)
        .labeledContentStyle(FormLabeledContentStyle())
        .toggleStyle(.switch)
        .buttonStyle(.bordered)
        #endif
    }

    #if os(macOS)
    private func sectionHeader(_ section: SectionConfiguration) -> some View {
        ForEach(section.header) { header in
            header.font(.body.weight(.bold))
                .accessibilityAddTraits(.isHeader)
                .padding(.horizontal, FormRowLayout.horizontalInset)
        }
    }

    private func sectionRows(_ section: SectionConfiguration) -> some View {
        let firstRowID = section.content.first?.id
        return VStack(spacing: 0) {
            ForEach(section.content) { row in
                if row.id != firstRowID {
                    Rectangle()
                        .fill(.primary.opacity(0.10))
                        .frame(height: pixelLength)
                        .accessibilityHidden(true)
                }
                row
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, FormRowLayout.verticalInset)
                    .frame(minHeight: FormRowLayout.minimumHeight)
            }
        }
        .padding(.horizontal, FormRowLayout.horizontalInset)
        .background(.primary.opacity(0.025), in: .rect(cornerRadius: 8))
    }

    private func sectionFooter(_ section: SectionConfiguration) -> some View {
        ForEach(section.footer) { footer in
            footer.font(.footnote)
                .foregroundStyle(.secondary)
                .padding(.horizontal, FormRowLayout.horizontalInset)
        }
    }
    #endif
}

/// A title and optional subtitle paired with a value, control, or action.
public struct FormRow<Content: View>: View {
    private let title: LocalizedStringKey
    private let subtitle: LocalizedStringKey?
    private let layout: FormRowLayout
    private let content: Content

    public init(
        _ title: LocalizedStringKey, subtitle: LocalizedStringKey? = nil,
        layout: FormRowLayout = .inline, @ViewBuilder content: () -> Content
    ) {
        self.title = title
        self.subtitle = subtitle
        self.layout = layout
        self.content = content()
    }

    public var body: some View {
        let label = FormLabel(title: title, subtitle: subtitle)
        switch layout {
        case .inline:
            LabeledContent { content } label: { label }
        case .stacked:
            VStack(alignment: .leading, spacing: 8) {
                label
                content
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

private struct FormLabel: View {
    let title: LocalizedStringKey
    let subtitle: LocalizedStringKey?

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
            if let subtitle {
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

/// A switch with optional supporting text.
public struct FormToggle: View {
    private let title: LocalizedStringKey
    private let subtitle: LocalizedStringKey?
    @Binding private var isOn: Bool

    public init(_ title: LocalizedStringKey, subtitle: LocalizedStringKey? = nil, isOn: Binding<Bool>) {
        self.title = title
        self.subtitle = subtitle
        _isOn = isOn
    }

    public var body: some View {
        #if os(iOS)
        Toggle(isOn: $isOn) { FormLabel(title: title, subtitle: subtitle) }
        #else
        FormRow(title, subtitle: subtitle) {
            Toggle(title, isOn: $isOn)
                .labelsHidden()
                .toggleStyle(.switch)
                .controlSize(.small)
        }
        #endif
    }
}

/// Read-only shortcut display. Supply spoken names for symbolic keys.
public struct FormShortcut: View {
    private let keys: [String]
    private let accessibilityLabel: LocalizedStringKey

    public init(_ keys: [String], accessibilityLabel: LocalizedStringKey) {
        self.keys = keys
        self.accessibilityLabel = accessibilityLabel
    }

    public var body: some View {
        HStack(spacing: 4) {
            ForEach(keys.indices, id: \.self) { index in
                Text(verbatim: keys[index])
                    .font(.caption.weight(.semibold))
                    .padding(.horizontal, 4)
                    .frame(minWidth: 17, minHeight: 17)
                    .background(.primary.opacity(0.09), in: .rect(cornerRadius: 4))
            }
        }
        .foregroundStyle(.secondary)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(accessibilityLabel))
    }
}

/// A menu for longer lists or a row of segments for a few short options.
public enum FormPickerStyle: Sendable {
    case menu
    case segmented
}

public struct FormPicker<Selection: Hashable, Content: View>: View {
    private let title: LocalizedStringKey
    private let subtitle: LocalizedStringKey?
    private let style: FormPickerStyle
    private let selection: Binding<Selection>
    private let content: Content

    public init(
        _ title: LocalizedStringKey, subtitle: LocalizedStringKey? = nil,
        selection: Binding<Selection>, style: FormPickerStyle = .menu,
        @ViewBuilder content: () -> Content
    ) {
        self.subtitle = subtitle
        self.title = title
        self.style = style
        self.selection = selection
        self.content = content()
    }

    public var body: some View {
        switch style {
        case .menu:
            menu
        case .segmented:
            FormRow(title, subtitle: subtitle, layout: .stacked) {
                Picker(title, selection: selection) { content }
                    .labelsHidden()
                    .pickerStyle(.segmented)
            }
        }
    }

    private var menu: some View {
        #if os(iOS)
        Picker(selection: selection) {
            content
        } label: {
            FormLabel(title: title, subtitle: subtitle)
        }
        .pickerStyle(.menu)
        #else
        FormRow(title, subtitle: subtitle) {
            Picker(title, selection: selection) { content }
                .labelsHidden()
                .pickerStyle(.menu)
                .buttonStyle(.borderless)
        }
        #endif
    }
}

private struct FormLabeledContentStyle: LabeledContentStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            configuration.label
                .frame(maxWidth: .infinity, alignment: .leading)
            configuration.content
                .multilineTextAlignment(.trailing)
        }
    }
}
