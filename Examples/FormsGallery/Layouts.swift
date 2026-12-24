import FormsUI
import SwiftUI

struct Layouts: View {
    @Binding var workshop: Workshop
    let edit: () -> Void
    @State private var expanded = true

    var body: some View {
        GroupedForm {
            Section {
                HStack(spacing: 12) {
                    Image(systemName: "leaf.fill")
                        .font(.title2)
                        .foregroundStyle(.white)
                        .frame(width: 42, height: 42)
                        .background(workshop.color, in: .rect(cornerRadius: 10))
                        .accessibilityHidden(true)
                    VStack(alignment: .leading, spacing: 3) {
                        Text(workshop.name.isEmpty ? "Untitled workshop" : workshop.name).bold()
                        Text("\(workshop.venue) · \(workshop.duration) min")
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Button("Edit", action: edit).buttonStyle(.bordered)
                }
                FormRow("Session", subtitle: "\(workshop.level)") {
                    Text(workshop.start, format: .dateTime.month().day().hour().minute())
                }
                FormRow("8 of \(workshop.seats) seats booked", layout: .stacked) {
                    ProgressView(value: 8, total: Double(workshop.seats))
                }
            } header: {
                Label("Preview", systemImage: "rectangle.on.rectangle")
            }

            Section {
                FormDisclosure("Materials") {
                    Text(workshop.notes.isEmpty ? "No materials listed." : workshop.notes)
                        .foregroundStyle(.secondary)
                        .textSelection(.enabled)
                }
                FormDisclosureButton("Reminders", isExpanded: $expanded)
                if expanded {
                    FormToggle("Email", isOn: $workshop.email)
                    FormToggle("Push notification", isOn: $workshop.notification)
                }
            } header: {
                Label("Details", systemImage: "list.bullet")
            } footer: {
                Text("Reminders go out one day before the workshop.")
            }

            Section {
                FormRow("Reset examples") {
                    HStack {
                        FormShortcut(["⇧", "⌘", "R"], accessibilityLabel: "Shift Command R")
                        Button("Reset") { workshop = Workshop() }
                            .keyboardShortcut("r", modifiers: [.command, .shift])
                            .buttonStyle(.bordered)
                    }
                }
            }
        }
    }
}
