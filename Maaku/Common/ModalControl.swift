import SwiftUI

protocol ModalControl: AnyObject, Observable {
    associatedtype SetupModifier: ViewModifier
    
    var setup: SetupModifier { get }
}

extension View {
    func setupModalControl(_ control: some ModalControl) -> some View {
        environment(control)
            .modifier(control.setup)
    }
}
