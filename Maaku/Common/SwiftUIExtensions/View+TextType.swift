import SwiftUI

extension View {
    func textTypeURL() -> some View {
        self
            #if os(iOS)
                .textContentType(.URL)
                .keyboardType(.URL)
            #endif
    }
}
