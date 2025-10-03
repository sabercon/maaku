import SwiftUI

struct DeleteButton: View {
    private let titleKey: LocalizedStringKey
    private let systemImage: String
    private let action: () -> Void

    @Environment(\.dismiss) private var dismiss

    init(
        _ titleKey: LocalizedStringKey = "Delete",
        systemImage: String = "trash",
        action: @escaping () -> Void,
    ) {
        self.titleKey = titleKey
        self.systemImage = systemImage
        self.action = action
    }

    var body: some View {
        Button(titleKey, systemImage: systemImage, role: .destructive, action: action)
    }
}

#Preview {
    DeleteButton {}
}
