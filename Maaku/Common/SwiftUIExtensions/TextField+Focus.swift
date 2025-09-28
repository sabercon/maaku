import SwiftUI

extension TextField {
    func defaultFocused() -> some View {
        modifier(DefaultFocusedModifier())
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
