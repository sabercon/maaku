import SwiftUI

struct FolderSection: View {
    private let root: Folder?

    init(root: Folder? = nil) {
        self.root = root
    }

    var body: some View {
        ExpandableSection("Folders", storageKey: storageKey) {
            FolderGroup(root: root) {
                row($0)
            }
        }
    }

    private var storageKey: String {
        let key = root?.key ?? "ROOT"

        return "\(key):FOLDERS"
    }

    private func row(_ folder: Folder) -> some View {
        FolderNavigate.Link(folder) {
            FolderRow($0)
        }
        .contextMenu { FolderActions.menu(folder) }
    }
}

#Preview(traits: .controls, .sampleData) {
    List {
        FolderSection()
    }
    .listStyle(.sidebar)
}
