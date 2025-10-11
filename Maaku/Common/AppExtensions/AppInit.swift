import SwiftUI

enum AppInit {
    static func common() {
        #if os(iOS)
            UITextField.appearance().clearButtonMode = .whileEditing
        #endif
    }
}
