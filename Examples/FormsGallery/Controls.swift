import FormsUI
import SwiftUI

struct Controls: View {
    @Binding var workshop: Workshop

    var body: some View {
        GroupedForm {
            Section {
                FormPicker("Skill level", selection: $workshop.level) {
                    ForEach(["Beginner", "Intermediate", "Advanced"], id: \.self) { level in
                        Text(level).tag(level)
                    }
                }
                FormPicker("Duration", selection: $workshop.duration, style: .segmented) {
                    ForEach([30, 60, 90], id: \.self) { minutes in
                        Text("\(minutes) min").tag(minutes)
                    }
                }
                FormDatePicker("Starts", selection: $workshop.start)
                FormColorPicker("Badge color", selection: $workshop.color, supportsOpacity: false)
            } header: {
                Label("Session", systemImage: "calendar")
            }

            Section {
                FormStepper("Seats", value: $workshop.seats, in: 8...40)
                FormToggle("Early bird pricing", subtitle: "For the first five bookings", isOn: $workshop.earlyBird)
                FormSlider("Discount", value: $workshop.discount, in: 0...0.5, step: 0.05)
                    .disabled(!workshop.earlyBird)
            } header: {
                Label("Registration", systemImage: "ticket")
            } footer: {
                let price = workshop.price * (workshop.earlyBird ? 1 - workshop.discount : 1)
                Text("First five tickets cost \(price, format: .currency(code: "USD")) each.")
            }
        }
    }
}
