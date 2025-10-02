import SwiftUI

struct FolderSection: View {
    private let root: Folder?

    init(root: Folder? = nil) {
        self.root = root
    }

    var body: some View {
        let key = root?.key ?? "ROOT"

        ExpandableSection("Folders", storageKey: "\(key):FOLDERS") {
            FolderGroup(root: root) { folder in
                FolderRow(folder)
                    .modifier(FolderNavigationAction(for: folder))
                    .modifier(FolderContextMenu(for: folder))
            }
        }
    }
}

#Preview(traits: .controls, .sampleData) {
    List {
        FolderSection(root: Folder.example)
    }
    .listStyle(.sidebar)
}
