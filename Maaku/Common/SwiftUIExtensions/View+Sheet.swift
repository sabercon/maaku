import SwiftUI

extension View {
    func navigationSheet<Item: Identifiable, Content: View>(
        item: Binding<Item?>,
        onDismiss: (() -> Void)? = nil,
        @ViewBuilder content: @escaping (Item) -> Content,
    ) -> some View {
        sheet(item: item, onDismiss: onDismiss) { item in
            NavigationStack {
                content(item)
            }
        }
    }

    func navigationSheet<Content: View>(
        isPresented: Binding<Bool>,
        onDismiss: (() -> Void)? = nil,
        @ViewBuilder content: @escaping () -> Content,
    ) -> some View {
        sheet(isPresented: isPresented, onDismiss: onDismiss) {
            NavigationStack {
                content()
            }
        }
    }

    func cancellableSheet<Item: Identifiable, Content: View>(
        item: Binding<Item?>,
        onDismiss: (() -> Void)? = nil,
        @ViewBuilder content: @escaping (Item) -> Content,
    ) -> some View {
        navigationSheet(item: item, onDismiss: onDismiss) { item in
            content(item).toolbar {
                ToolbarCancelButton()
            }
        }
    }

    func cancellableSheet<Content: View>(
        isPresented: Binding<Bool>,
        onDismiss: (() -> Void)? = nil,
        @ViewBuilder content: @escaping () -> Content,
    ) -> some View {
        navigationSheet(isPresented: isPresented, onDismiss: onDismiss) {
            content().toolbar {
                ToolbarCancelButton()
            }
        }
    }
}
