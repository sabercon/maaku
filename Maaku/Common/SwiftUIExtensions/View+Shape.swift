import SwiftUI

extension View {
    func clipRect(cornerRadius: CGFloat = 12) -> some View {
        clipShape(.rect(cornerRadius: cornerRadius))
    }
}
