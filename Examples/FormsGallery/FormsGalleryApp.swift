import SwiftUI

@main
struct FormsGalleryApp: App {
    var body: some Scene {
        WindowGroup("Forms Gallery") {
            Gallery()
                .tint(.indigo)
                #if os(macOS)
                .frame(minWidth: 460, minHeight: 420)
                #endif
        }
        #if os(macOS)
        .defaultSize(width: 520, height: 600)
        #endif
    }
}

struct Workshop {
    var name = "Botanical drawing"
    var accessCode = "garden"
    var price = 35.0
    var notes = "Bring a sketchbook and a soft pencil.\nWe’ll supply the watercolor sets."
    var venue = "Glasshouse"
    var level = "Beginner"
    var duration = 60
    var color = Color.indigo
    var start = Calendar.current.nextDate(
        after: .now, matching: DateComponents(hour: 10, minute: 30, weekday: 7),
        matchingPolicy: .nextTime
    ) ?? .now
    var seats = 16
    var discount = 0.25
    var earlyBird = true
    var email = true
    var notification = false
}

struct Gallery: View {
    enum Page: String, CaseIterable {
        case fields = "Fields"
        case controls = "Controls"
        case layouts = "Layouts"

        var symbol: String {
            switch self {
            case .fields: "text.cursor"
            case .controls: "slider.horizontal.3"
            case .layouts: "rectangle.3.group"
            }
        }
    }

    @State private var page = Page.fields
    @State private var workshop = Workshop()

    var body: some View {
        #if os(macOS)
        VStack(spacing: 0) {
            Picker("Examples", selection: $page) {
                ForEach(Page.allCases, id: \.self) { item in
                    Text(item.rawValue).tag(item)
                }
            }
            .labelsHidden()
            .pickerStyle(.segmented)
            .padding(.horizontal, 20)
            .padding(.top, 16)

            examples(page)
        }
        #else
        TabView(selection: $page) {
            ForEach(Page.allCases, id: \.self) { item in
                Tab(item.rawValue, systemImage: item.symbol, value: item) {
                    NavigationStack {
                        examples(item)
                            .navigationTitle(item.rawValue)
                            .navigationBarTitleDisplayMode(.inline)
                    }
                }
            }
        }
        #endif
    }

    @ViewBuilder
    private func examples(_ page: Page) -> some View {
        switch page {
        case .fields:
            Fields(workshop: $workshop)
        case .controls:
            Controls(workshop: $workshop)
        case .layouts:
            Layouts(workshop: $workshop) { self.page = .fields }
        }
    }
}
