import SwiftUI

struct BookmarkMoveView: View {
    private let bookmarks: [Bookmark]

    init(_ bookmark: Bookmark) {
        self.init([bookmark])
    }

    init(_ bookmarks: [Bookmark]) {
        self.bookmarks = bookmarks
    }

    var body: some View {
        FolderSelectView(canSelect: canSelect, onSelect: onSelect)
    }

    private func canSelect(_ folder: Folder?) -> Bool {
        bookmarks.allSatisfy { $0.isSoftDeleted || $0.folder != folder }
    }

    private func onSelect(_ folder: Folder?) {
        bookmarks
            .filter { $0.isSoftDeleted }
            .forEach { $0.deletedAt = nil }
        folder.append(bookmarks)
    }
}

#Preview(traits: .sampleData) {
    NavigationStack {
        BookmarkMoveView(.example())
    }
}
