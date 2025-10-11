import SwiftUI

extension View {
    func macOSForm() -> some View {
        self
            #if os(macOS)
                .padding()
            #endif
    }

    func macOSList() -> some View {
        self
            #if os(macOS)
                .frame(idealHeight: 400)
            #endif
    }

    func macOSListRow() -> some View {
        self
            #if os(macOS)
                .listRowSeparator(.hidden)
                .listRowInsets(.all, 6)
            #endif
    }
}
