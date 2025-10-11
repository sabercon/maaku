import SwiftUI

struct FolderContextMenu: ViewModifier {
    private let folder: Folder

    init(for folder: Folder) {
        self.folder = folder
    }

    func body(content: Content) -> some View {
        content.contextMenu {
            #if os(iOS)
                ControlGroup {
                    FolderRename.Button(folder)
                    FolderMove.Button(folder)
                    FolderDelete.Button(folder)
                }
            #elseif os(macOS)
                Section {
                    FolderRename.Button(folder)
                    FolderMove.Button(folder)
                    FolderDelete.Button(folder)
                }
            #endif

            FolderQuickAdd.Button(parent: folder)
        }
    }
}

#Preview(traits: .controls) {
    Text("Folder")
        .modifier(FolderContextMenu(for: .exampleRoot()))
}
