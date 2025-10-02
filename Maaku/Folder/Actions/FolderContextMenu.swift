import SwiftUI

struct FolderContextMenu: ViewModifier {
    private let folder: Folder

    init(for folder: Folder) {
        self.folder = folder
    }

    func body(content: Content) -> some View {
        content.contextMenu {
            ControlGroup {
                FolderRename.Button(folder)
                FolderMove.Button(folder)
                FolderDelete.Button(folder)
            }

            FolderQuickAdd.Button(parent: folder)
        }
    }
}

#Preview(traits: .controls) {
    Text("Folder")
        .modifier(FolderContextMenu(for: Folder.example))
}
