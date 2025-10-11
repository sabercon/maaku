import SwiftUI

extension View {
    func withCancelButton(action: (() -> Void)? = nil) -> some View {
        modifier(WithCancelButtonModifier(action: action))
    }

    func withConfirmButton(disabled: Bool = false, action: (() -> Void)? = nil) -> some View {
        modifier(WithConfirmButtonModifier(disabled: disabled, action: action))
    }
}

struct ToolbarCancelButton: ToolbarContent {
    private let action: (() -> Void)?

    init(action: (() -> Void)? = nil) {
        self.action = action
    }

    var body: some ToolbarContent {
        ToolbarItem(placement: .cancellationAction) {
            Button(role: .cancel) {
                action?()
            }
        }
    }
}

struct ToolbarConfirmButton: ToolbarContent {
    private let disabled: Bool
    private let action: (() -> Void)?

    @Environment(\.dismiss) private var dismiss

    init(disabled: Bool = false, action: (() -> Void)? = nil) {
        self.disabled = disabled
        self.action = action
    }

    var body: some ToolbarContent {
        ToolbarItem(placement: .confirmationAction) {
            Button(role: .confirm) {
                action?()
                dismiss()
            }
            .disabled(disabled)
        }
    }
}

struct WithCancelButtonModifier: ViewModifier {
    private let action: (() -> Void)?

    @Environment(\.dismiss) private var dismiss

    init(action: (() -> Void)? = nil) {
        self.action = action
    }

    func body(content: Content) -> some View {
        content
            .toolbar {
                ToolbarCancelButton {
                    action?()
                    dismiss()
                }
            }
    }
}

struct WithConfirmButtonModifier: ViewModifier {
    private let disabled: Bool
    private let action: (() -> Void)?

    @Environment(\.dismiss) private var dismiss

    init(disabled: Bool = false, action: (() -> Void)? = nil) {
        self.disabled = disabled
        self.action = action
    }

    func body(content: Content) -> some View {
        content
            .toolbar {
                ToolbarConfirmButton(disabled: disabled) {
                    action?()
                    dismiss()
                }
            }
    }
}

#Preview {
    @Previewable @State var showSheet = false

    Button("Show Sheet") {
        showSheet = true
    }
    .navigationSheet(isPresented: $showSheet) {
        Text("Sheet")
            .withCancelButton()
            .withConfirmButton()
    }
}
