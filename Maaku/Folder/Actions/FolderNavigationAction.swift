import SwiftUI

struct FolderNavigationAction: ViewModifier {
    private let folder: Folder

    init(for folder: Folder) {
        self.folder = folder
    }

    func body(content: Content) -> some View {
        content.toNavigationLink(value: NavigationTarget.folder(folder))
    }
}

#Preview {
    NavigationStack {
        Text("Folder")
            .modifier(FolderNavigationAction(for: .exampleRoot()))
    }
}
