import SwiftUI

struct FolderRow: View {
    private let folder: Folder
    private let isRenamed: Bool
    private let isEdited: Bool

    @State private var newName: String

    init(_ folder: Folder, isRenamed: Bool = false, isEdited: Bool = false) {
        self.folder = folder
        self.isRenamed = isRenamed
        self.isEdited = isEdited

        self.newName = folder.name
    }

    var body: some View {
        Label {
            title
            Spacer()
            actionButton
        } icon: {
            Image(systemName: "folder")
        }
        .badge(folder.bookmarkCount)
    }

    @ViewBuilder private var title: some View {
        if isRenamed {
            TextField("", text: $newName)
                .textFieldStyle(.roundedBorder)
                .onSubmit { rename() }
        } else {
            Text(folder.name)
        }
    }

    @ViewBuilder private var actionButton: some View {
        if isEdited {
            Button("Menu", systemImage: "ellipsis.circle") {

            }
        }
    }

    private func rename() {
        if !newName.isEmpty {
            folder.update(name: .to(newName))
        }
    }
}

#Preview {
    List {
        FolderRow(.exampleRoot())
        FolderRow(.exampleRootWithBookmarks())
        FolderRow(.exampleRoot(), isRenamed: true)
        FolderRow(.exampleRootWithBookmarks(), isRenamed: true)
        FolderRow(.exampleRoot(), isEdited: true)
        FolderRow(.exampleRootWithBookmarks(), isEdited: true)
        FolderRow(.exampleRoot(), isRenamed: true, isEdited: true)
        FolderRow(.exampleRootWithBookmarks(), isRenamed: true, isEdited: true)
    }
}
