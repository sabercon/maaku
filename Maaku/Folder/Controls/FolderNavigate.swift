import SwiftUI

enum FolderNavigate {
    struct Link<Label: View>: View {
        private let folder: Folder
        private let label: Label

        init(_ folder: Folder, @ViewBuilder label: (Folder) -> Label) {
            self.folder = folder
            self.label = label(folder)
        }

        var body: some View {
            label.toNavigationLink(value: NavigationTarget.folder(folder))
        }
    }
}

#Preview {
    FolderNavigate.Link(Folder.exampleRoot()) { _ in
        Text("NAVIGATE")
    }
}
