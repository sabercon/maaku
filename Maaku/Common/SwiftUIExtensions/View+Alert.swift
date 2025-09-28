import SwiftUI

extension View {
    func alert<A: View, T>(
        _ titleKey: LocalizedStringKey,
        item: Binding<T?>,
        @ViewBuilder actions: (T) -> A,
    ) -> some View {
        alert(
            titleKey,
            isPresented: item.toBool(),
            presenting: item.wrappedValue,
            actions: actions,
        )
    }

    func alert<A: View, M: View, T>(
        _ titleKey: LocalizedStringKey,
        item: Binding<T?>,
        @ViewBuilder actions: (T) -> A,
        @ViewBuilder message: (T) -> M,
    ) -> some View {
        alert(
            titleKey,
            isPresented: item.toBool(),
            presenting: item.wrappedValue,
            actions: actions,
            message: message,
        )
    }

    func messageAlert<M: View>(
        _ titleKey: LocalizedStringKey,
        isPresented: Binding<Bool>,
        @ViewBuilder message: () -> M,
    ) -> some View {
        alert(titleKey, isPresented: isPresented, actions: {}, message: message)
    }

    func cancellableAlert<A: View>(
        _ titleKey: LocalizedStringKey,
        isPresented: Binding<Bool>,
        @ViewBuilder actions: () -> A,
    ) -> some View {
        alert(titleKey, isPresented: isPresented) {
            actions()
            Button(role: .cancel) {}
        }
    }

    func cancellableAlert<A: View, M: View>(
        _ titleKey: LocalizedStringKey,
        isPresented: Binding<Bool>,
        @ViewBuilder actions: () -> A,
        @ViewBuilder message: () -> M,
    ) -> some View {
        alert(titleKey, isPresented: isPresented) {
            actions()
            Button(role: .cancel) {}
        } message: {
            message()
        }
    }

    func cancellableAlert<A: View, T>(
        _ titleKey: LocalizedStringKey,
        isPresented: Binding<Bool>,
        presenting: T?,
        @ViewBuilder actions: (T) -> A,
    ) -> some View {
        alert(titleKey, isPresented: isPresented, presenting: presenting) {
            actions($0)
            Button(role: .cancel) {}
        }
    }

    func cancellableAlert<A: View, M: View, T>(
        _ titleKey: LocalizedStringKey,
        isPresented: Binding<Bool>,
        presenting: T?,
        @ViewBuilder actions: (T) -> A,
        @ViewBuilder message: (T) -> M,
    ) -> some View {
        alert(titleKey, isPresented: isPresented, presenting: presenting) {
            actions($0)
            Button(role: .cancel) {}
        } message: {
            message($0)
        }
    }

    func cancellableAlert<A: View, T>(
        _ titleKey: LocalizedStringKey,
        item: Binding<T?>,
        @ViewBuilder actions: (T) -> A,
    ) -> some View {
        alert(titleKey, item: item) {
            actions($0)
            Button("Cancel", role: .cancel) {}
        }
    }

    func cancellableAlert<A: View, M: View, T>(
        _ titleKey: LocalizedStringKey,
        item: Binding<T?>,
        @ViewBuilder actions: (T) -> A,
        @ViewBuilder message: (T) -> M,
    ) -> some View {
        alert(titleKey, item: item) {
            actions($0)
            Button("Cancel", role: .cancel) {}
        } message: {
            message($0)
        }
    }
}
