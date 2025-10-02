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
    // Trigger the init of bookmark examples
    let _ = Bookmark.examples

    List(Folder.examples) {
        FolderRow($0)
    }
}
