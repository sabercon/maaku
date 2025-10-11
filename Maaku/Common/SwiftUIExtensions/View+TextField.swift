import SwiftUI

extension View {
    func defaultFocused() -> some View {
        modifier(DefaultFocusedModifier())
    }

    func defaultAllSelected() -> some View {
        modifier(DefaultAllSelectedModifier())
    }
}

struct DefaultFocusedModifier: ViewModifier {
    @FocusState private var isFocused: Bool

    func body(content: Content) -> some View {
        content.focused($isFocused)
            // FIXME: `defaultFocus` is not working in iOS now
            .defaultFocus($isFocused, true, priority: .userInitiated)
            .onAppear {
                isFocused = true
            }
    }
}

struct DefaultAllSelectedModifier: ViewModifier {
    func body(content: Content) -> some View {
        #if os(iOS)
            content.onReceive(
                NotificationCenter.default.publisher(
                    for: UITextField.textDidBeginEditingNotification)
            ) {
                if let textField = $0.object as? UITextField {
                    textField.selectAll(nil)
                }
            }
        #elseif os(macOS)
            content.onReceive(
                NotificationCenter.default.publisher(
                    for: NSTextField.textDidBeginEditingNotification)
            ) { notification in
                guard let textField = notification.object as? NSObject else { return }

                if textField.responds(to: #selector(NSTextField.selectAll(_:))) {
                    textField.perform(#selector(NSTextField.selectAll(_:)), with: nil)
                }
            }
        #endif
    }
}
