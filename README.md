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

## License

Extracted from [Swift Settings UI](https://github.com/gabriel/swift-settings-ui), originally part of [Fritz](https://github.com/gabriel/fritz). Released under the [GNU Affero General Public License v3.0](LICENSE).
