import SwiftUI

protocol ModalControl: AnyObject, Observable {
    associatedtype SetupModifier: ViewModifier

    var setup: SetupModifier { get }
}

nonisolated class EmptyModalControl: ModalControl {
    var setup: some ViewModifier {
        Setup()
    }

    struct Setup: ViewModifier {
        func body(content: Content) -> some View {
            content
        }
    }
}

extension View {
    func setupModalControl(_ control: some ModalControl) -> some View {
        environment(control)
            .modifier(control.setup)
    }
}
