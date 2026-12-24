# Swift Forms UI

Build grouped forms for iPhone, iPad, and Mac with SwiftUI. Requires Swift 6 and iOS 18+ or macOS 15+. The package has no dependencies.

## Forms Gallery

Open [FormsGallery.xcodeproj](Examples/FormsGallery.xcodeproj) in Xcode, choose **FormsGallery** and run on My Mac or an iPhone or iPad simulator. The app uses the local package. Edit a workshop, change its venue or seat count, then open **Layouts** to see the updated preview. **Reset** restores the sample data.

### [Fields](Examples/FormsGallery/Fields.swift)

Use `FormTextField` with a string or a formatted value such as a price. `FormSecureField` masks the access code, `FormTextEditor` handles multiple lines, and `FormSearchField` filters the venue list as you type.

<p>
  <img src="docs/screenshots/mac-fields.png" width="500" alt="Mac workshop form with title, currency, masked access code, multiline materials and a searchable venue list.">
  <img src="docs/screenshots/iphone-fields.png" width="260" alt="The same fields in an iPhone grouped form with Glasshouse selected.">
</p>

### [Controls](Examples/FormsGallery/Controls.swift)

`FormPicker` presents a menu by default. Pass `style: .segmented` for a few short choices. Set the start with `FormDatePicker`, choose a badge with `FormColorPicker`, and adjust capacity with `FormStepper`. Turning off the `FormToggle` disables the `FormSlider` and updates the price in the section footer.

<p>
  <img src="docs/screenshots/mac-controls.png" width="500" alt="Mac session and registration controls with segmented duration, date and time, color well, seat stepper, switch and 25% discount slider.">
  <img src="docs/screenshots/iphone-controls.png" width="260" alt="iPhone controls with a skill menu, compact date and time pickers, color wheel, stepper, switch and stepped slider.">
</p>

### [Layouts](Examples/FormsGallery/Layouts.swift)

Combine custom views and SwiftUI sections in `GroupedForm`. `FormRow` puts content beside the label by default. Use `layout: .stacked` to put a wider view such as a progress bar below it. **Materials** expands inline with `FormDisclosure`. **Reminders** uses `FormDisclosureButton` to reveal separate rows. The reset row pairs a `FormShortcut` with a button that handles the shortcut.

<p>
  <img src="docs/screenshots/mac-layouts.png" width="500" alt="Mac workshop preview with an Edit action, subtitle, stacked progress bar, expanded materials and reminders, and Shift-Command-R shortcut.">
  <img src="docs/screenshots/iphone-layouts.png" width="260" alt="iPhone preview with Materials collapsed, Reminders expanded, a section footer and a Reset button.">
</p>

## Install

For the gallery APIs, use a checkout that includes them. The 0.1.0 release includes the original grouped rows, menu picker, switch and shortcut.

To depend on a tagged release with Swift Package Manager, add the package to your dependencies.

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

## License

Extracted from [Swift Settings UI](https://github.com/gabriel/swift-settings-ui), originally part of [Fritz](https://github.com/gabriel/fritz). Released under the [GNU Affero General Public License v3.0](LICENSE).
