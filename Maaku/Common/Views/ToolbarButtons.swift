import SwiftUI

struct ToolbarCancelButton: ToolbarContent {
    private let action: (() -> Void)?

    @Environment(\.dismiss) private var dismiss

    init(action: (() -> Void)? = nil) {
        self.action = action
    }

    var body: some ToolbarContent {
        ToolbarItem(placement: .cancellationAction) {
            Button(role: .cancel) {
                action?()
                dismiss()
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

#Preview {
    @Previewable @State var showSheet = false

    Button("Show Sheet") {
        showSheet = true
    }
    .navigationSheet(isPresented: $showSheet) {
        Text("Sheet")
            .toolbar {
                ToolbarCancelButton()
                ToolbarConfirmButton()
            }
    }
}
