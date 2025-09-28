import SwiftUI

extension EnvironmentValues {
    @Entry var windowHorizontalSizeClass: UserInterfaceSizeClass?
}

/// This modifier should be used at the top level view that occupies the whole horizontal window.
struct WindowHorizontalSizeClassSetup: ViewModifier {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    func body(content: Content) -> some View {
        content.environment(\.windowHorizontalSizeClass, horizontalSizeClass)
    }
}
