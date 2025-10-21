import SwiftUI

@propertyWrapper struct IsEditing: DynamicProperty {
    #if os(iOS)
        @Environment(\.editMode) private var editMode
    #endif

    var wrappedValue: Bool {
        #if os(iOS)
            editMode?.wrappedValue.isEditing == true
        #elseif os(macOS)
            false
        #endif
    }

    func exitEditMode() {
        #if os(iOS)
            editMode?.wrappedValue = .inactive
        #endif
    }
}

extension View {
    func hiddenOnEditing() -> some View {
        modifier(HiddenOnEditingModifier())
    }

    func visibleOnEditing() -> some View {
        modifier(VisibleOnEditingModifier())
    }

    func navigationBarBackButtonHiddenOnEditing() -> some View {
        modifier(NavigationBarBackButtonHiddenOnEditingModifier())
    }
}

struct HiddenOnEditingModifier: ViewModifier {
    @IsEditing private var isEditing

    func body(content: Content) -> some View {
        if !isEditing {
            content
        }
    }
}

struct VisibleOnEditingModifier: ViewModifier {
    @IsEditing private var isEditing

    func body(content: Content) -> some View {
        if isEditing {
            content
        }
    }
}

struct NavigationBarBackButtonHiddenOnEditingModifier: ViewModifier {
    @IsEditing private var isEditing

    func body(content: Content) -> some View {
        content.navigationBarBackButtonHidden(isEditing)
    }
}
