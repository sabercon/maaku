import SwiftUI

protocol LocalizedAlert {
    associatedtype Body: View

    var title: LocalizedStringKey { get }

    var message: LocalizedStringKey? { get }

    @ViewBuilder var actions: Body { get }
}

extension LocalizedAlert {
    var message: LocalizedStringKey? { nil }

    @ViewBuilder var actions: some View {}
}

extension View {
    func alert<A: LocalizedAlert>(_ item: Binding<A?>) -> some View {
        alert(item.wrappedValue?.title ?? "", item: item) {
            $0.actions
        } message: {
            if let msg = $0.message { Text(msg) }
        }
    }
}
