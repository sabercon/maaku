import SwiftUI

@Observable class SettingsModal: ModalControl {
    private var isPresented = false

    struct Button: View {

        @Environment(SettingsModal.self) private var control

        var body: some View {
            SwiftUI.Button("Settings", systemImage: "gear") {
                control.isPresented = true
            }
        }
    }

    var setup: some ViewModifier {
        Setup(control: self)
    }

    private struct Setup: ViewModifier {
        @Bindable var control: SettingsModal

        func body(content: Content) -> some View {
            content.cancellableSheet(isPresented: $control.isPresented) {
                SettingsView()
            }
        }
    }
}

#Preview {
    SettingsModal.Button()
        .setupModalControl(SettingsModal())
}
