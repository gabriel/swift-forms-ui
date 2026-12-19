import SwiftUI

/// An expandable row in a grouped form. The contents can include selectable text or controls.
public struct FormDisclosure<Content: View>: View {
    private let title: LocalizedStringKey
    private let content: () -> Content
    @State private var isExpanded = false

    public init(_ title: LocalizedStringKey, @ViewBuilder content: @escaping () -> Content) {
        self.title = title
        self.content = content
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            FormDisclosureButton(title, isExpanded: $isExpanded)
            if isExpanded { content() }
        }
    }
}

/// A full-width disclosure button for fields that occupy separate rows in a section.
public struct FormDisclosureButton: View {
    private let title: LocalizedStringKey
    @Binding private var isExpanded: Bool

    public init(_ title: LocalizedStringKey, isExpanded: Binding<Bool>) {
        self.title = title
        _isExpanded = isExpanded
    }

    public var body: some View {
        Button {
            isExpanded.toggle()
        } label: {
            HStack {
                Text(title)
                Spacer()
                Image(systemName: isExpanded ? "chevron.down" : "chevron.forward")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)
            }
            #if os(macOS)
            // Include the form's outer padding in the button's hit target.
            .padding(.horizontal, FormRowLayout.horizontalInset)
            .padding(.vertical, FormRowLayout.verticalInset)
            .frame(minHeight: FormRowLayout.minimumHeight)
            #else
            .frame(minHeight: 44)
            #endif
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityValue(isExpanded ? "Expanded" : "Collapsed")
        #if os(macOS)
        .padding(.horizontal, -FormRowLayout.horizontalInset)
        .padding(.vertical, -FormRowLayout.verticalInset)
        #endif
    }
}
