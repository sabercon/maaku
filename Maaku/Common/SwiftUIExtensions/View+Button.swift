import SwiftUI

extension View {
    func toButton(role: ButtonRole? = nil, action: @escaping () -> Void) -> Button<Self> {
        Button(role: role, action: action) { self }
    }
}
