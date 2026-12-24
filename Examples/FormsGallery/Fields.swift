import FormsUI
import SwiftUI

struct Fields: View {
    @Binding var workshop: Workshop
    @State private var query = ""
    private let venues = ["Art studio", "Glasshouse", "Roof garden"]

    var body: some View {
        GroupedForm {
            Section {
                FormTextField("Title", text: $workshop.name, prompt: Text("Workshop name"))
                FormTextField("Price", value: $workshop.price, format: .currency(code: "USD"))
                    #if os(iOS)
                    .keyboardType(.decimalPad)
                    #endif
                FormSecureField("Access code", subtitle: "For invited guests", text: $workshop.accessCode)
                FormTextEditor("Materials", text: $workshop.notes)
            } header: {
                Label("Workshop", systemImage: "pencil.and.outline")
            }

            Section {
                FormSearchField("Search venues", text: $query)
                let matches = venues.filter { query.isEmpty || $0.localizedStandardContains(query) }
                if matches.isEmpty {
                    Text("No matching venues").foregroundStyle(.secondary)
                }
                ForEach(matches, id: \.self) { venue in
                    Button {
                        workshop.venue = venue
                    } label: {
                        HStack {
                            Text(venue)
                            Spacer()
                            if venue == workshop.venue {
                                Image(systemName: "checkmark")
                                    .foregroundStyle(.tint)
                                    .accessibilityHidden(true)
                            }
                        }
                        .contentShape(.rect)
                    }
                    .buttonStyle(.plain)
                    .accessibilityAddTraits(venue == workshop.venue ? .isSelected : [])
                }
            } header: {
                Label("Venue", systemImage: "mappin.and.ellipse")
            }
        }
        .scrollDismissesKeyboard(.interactively)
    }
}
