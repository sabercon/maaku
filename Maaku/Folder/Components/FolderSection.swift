import SwiftUI

struct FolderSection: View {
    private let root: Folder?

    @State private var folderHovered: Folder?
    @State private var folderRenamed: Folder?
    @FocusState private var folderFocused: Folder?

    @IsEditing private var isEditing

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
        let isEdited = isEditing || folderHovered == folder

        return FolderNavigate.Link(folder) {
            if folderRenamed == folder {
                FolderRow($0, isRenamed: true, isEdited: isEdited)
                    .focused($folderFocused, equals: folder)
                    .onChange(of: folderFocused) { _, newValue in
                        if newValue != folder && folderRenamed == folder { folderRenamed = nil }
                    }
            } else {
                FolderRow($0, isEdited: isEdited)
            }
        }
        .contextMenu { FolderActions.menu(folder) }
        .renameAction {
            folderRenamed = folder
            Task {
                folderFocused = folder
            }
        }
        .onHover {
            if $0 {
                folderHovered = folder
            } else if folderHovered == folder {
                folderHovered = nil
            }
        }
    }
}

#Preview(traits: .controls, .sampleData) {
    List {
        FolderSection()
    }
    .listStyle(.sidebar)
}
