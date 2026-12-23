import SwiftUI

/// An integer stepper with a visible, localized count.
public struct FormStepper: View {
    private let title: LocalizedStringKey
    private let subtitle: LocalizedStringKey?
    @Binding private var value: Int
    private let bounds: ClosedRange<Int>
    private let step: Int

    public init(
        _ title: LocalizedStringKey, subtitle: LocalizedStringKey? = nil,
        value: Binding<Int>, in bounds: ClosedRange<Int>, step: Int = 1
    ) {
        self.title = title
        self.subtitle = subtitle
        _value = value
        self.bounds = bounds
        self.step = step
    }

    public var body: some View {
        FormRow(title, subtitle: subtitle) {
            HStack {
                Text(value, format: .number).monospacedDigit().accessibilityHidden(true)
                Stepper(title, value: $value, in: bounds, step: step)
                    .labelsHidden()
                    .accessibilityValue(Text(value, format: .number))
            }
        }
    }
}

/// A full-width slider with a live value. By default, displays a fraction as a percentage.
public struct FormSlider<Format: FormatStyle>: View
where Format.FormatInput == Double, Format.FormatOutput == String {
    private let title: LocalizedStringKey
    private let subtitle: LocalizedStringKey?
    @Binding private var value: Double
    private let bounds: ClosedRange<Double>
    private let step: Double?
    private let format: Format

    public init(
        _ title: LocalizedStringKey, subtitle: LocalizedStringKey? = nil,
        value: Binding<Double>, in bounds: ClosedRange<Double> = 0...1,
        step: Double? = nil, format: Format = .percent
    ) {
        self.title = title
        self.subtitle = subtitle
        _value = value
        self.bounds = bounds
        self.step = step
        self.format = format
    }

    public var body: some View {
        VStack(spacing: 8) {
            FormRow(title, subtitle: subtitle) {
                Text(value, format: format).monospacedDigit()
            }
            slider
                .labelsHidden()
                .accessibilityValue(Text(value, format: format))
        }
    }

    private var slider: some View {
        if let step {
            Slider(value: $value, in: bounds, step: step) { Text(title) }
        } else {
            Slider(value: $value, in: bounds) { Text(title) }
        }
    }
}

/// A compact date, time, or combined date and time picker.
public struct FormDatePicker: View {
    private let title: LocalizedStringKey
    private let subtitle: LocalizedStringKey?
    private let picker: DatePicker<Text>

    public init(
        _ title: LocalizedStringKey, subtitle: LocalizedStringKey? = nil,
        selection: Binding<Date>, in bounds: ClosedRange<Date> = .distantPast ... .distantFuture,
        displayedComponents: DatePickerComponents = [.date, .hourAndMinute]
    ) {
        self.title = title
        self.subtitle = subtitle
        picker = DatePicker(title, selection: selection, in: bounds, displayedComponents: displayedComponents)
    }

    public var body: some View {
        FormRow(title, subtitle: subtitle) {
            picker.labelsHidden().datePickerStyle(.compact)
        }
    }
}

/// A native color well with optional opacity editing.
public struct FormColorPicker: View {
    private let title: LocalizedStringKey
    private let subtitle: LocalizedStringKey?
    private let picker: ColorPicker<Text>

    public init(
        _ title: LocalizedStringKey, subtitle: LocalizedStringKey? = nil,
        selection: Binding<Color>, supportsOpacity: Bool = true
    ) {
        self.title = title
        self.subtitle = subtitle
        picker = ColorPicker(title, selection: selection, supportsOpacity: supportsOpacity)
    }

    public var body: some View {
        FormRow(title, subtitle: subtitle) {
            picker.labelsHidden()
        }
    }
}
