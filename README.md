# Swift Forms UI

Build grouped forms for iPhone, iPad, and Mac with SwiftUI. Requires Swift 6 and iOS 18+ or macOS 15+. The package has no dependencies.

<img src="docs/order-form.png" width="460" alt="Grouped macOS order form with a quantity picker, express delivery switch, total, address edit button, and Command-Return shortcut to place the order.">

## Install

Add the package to your Swift Package Manager dependencies.

```swift
.package(url: "https://github.com/gabriel/swift-forms-ui.git", from: "0.1.0")
```

Add `.product(name: "FormsUI", package: "swift-forms-ui")` to your target's dependencies.

## Example

```swift
import FormsUI
import SwiftUI

struct OrderForm: View {
    @State private var express = false
    @State private var quantity = 1

    var body: some View {
        GroupedForm {
            Section("Order") {
                FormPicker("Quantity", selection: $quantity) {
                    ForEach(1...5, id: \.self) { count in
                        Text("\(count)").tag(count)
                    }
                }
                FormToggle("Express delivery", subtitle: "Arrives tomorrow", isOn: $express)
                FormRow("Items") { Text("\(quantity)") }
            }
        }
    }
}
```

Use SwiftUI sections, headers, footers, and controls inside `GroupedForm`. On iOS it uses a native grouped form. On macOS it provides a scroll view with inset dividers and trailing controls.

`FormRow`, `FormPicker`, and `FormToggle` accept an optional `subtitle:`. A row can also display an action or a read-only shortcut such as `FormShortcut(["⌘", "↩"], accessibilityLabel: "Command Return")`. Your app owns navigation, state, and keyboard handling.

## Inline search

Place `FormSearchField` above a form to keep search visible as the results scroll.
It uses `NSSearchField` on macOS and `UISearchTextField` on iOS. The binding
updates as you type or clear the field. The host decides which records match.

```swift
import FormsUI
import SwiftUI

struct CitySearch: View {
    let cities: [String]
    @State private var query = ""

    var body: some View {
        let matches = cities.filter { query.isEmpty || $0.localizedStandardContains(query) }
        VStack {
            FormSearchField("Search cities", text: $query)
                .padding(.horizontal)
            if matches.isEmpty {
                ContentUnavailableView.search(text: query)
            } else {
                GroupedForm {
                    Section("Cities") {
                        ForEach(matches, id: \.self) { city in Text(city) }
                    }
                }
            }
        }
    }
}
```

For inline search, select a package revision that includes `FormSearchField`.

## Expandable rows

Use `FormDisclosure` for inline content. It starts collapsed and owns its expansion state. The whole header responds to clicks, including the space between the title and chevron. Expanded text and controls sit outside the button.

Use `FormDisclosureButton` with a binding when the parent controls expansion or the extra fields need separate rows. Place those rows beside the button in the same section.

```swift
import FormsUI
import SwiftUI

struct DeliveryOptions: View {
    @State private var advanced = false
    @State private var signature = false

    var body: some View {
        GroupedForm {
            Section {
                FormDisclosure("Instructions") {
                    Text("Collect your parcel at the front desk.").textSelection(.enabled)
                }
                FormDisclosureButton("Advanced", isExpanded: $advanced)
                if advanced {
                    FormToggle("Require signature", isOn: $signature)
                }
            }
        }
    }
}
```

The disclosure controls were added after 0.1.0. Use a revision that includes them if your resolved version is still 0.1.0.

## License

Extracted from [Swift Settings UI](https://github.com/gabriel/swift-settings-ui), originally part of [Fritz](https://github.com/gabriel/fritz). Released under the [GNU Affero General Public License v3.0](LICENSE).
