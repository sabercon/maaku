import SwiftUI

nonisolated enum Pasteboard {
    static var string: String? {
        #if os(iOS)
            UIPasteboard.general.string
        #elseif os(macOS)
            NSPasteboard.general.string(forType: .string)
        #endif
    }

    static func setString(_ text: String) {
        #if os(iOS)
            UIPasteboard.general.string = text
        #elseif os(macOS)
            NSPasteboard.general.clearContents()
            NSPasteboard.general.setString(text, forType: .string)
        #endif
    }
}
