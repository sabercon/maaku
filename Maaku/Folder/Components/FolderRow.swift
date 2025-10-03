import SwiftUI

struct FolderRow: View {
    private let folder: Folder

    init(_ folder: Folder) {
        self.folder = folder
    }

    var body: some View {
        Label(folder.name, systemImage: "folder")
            .badge(folder.bookmarks.count)
    }
}

#Preview {
    List {
        FolderRow(.exampleRoot())
        FolderRow(.exampleRootWithBookmarks())
        FolderRow(.exampleLeaf())
        FolderRow(.exampleLeafWithBookmarks())
    }
}
