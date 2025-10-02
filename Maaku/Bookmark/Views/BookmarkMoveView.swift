import SwiftUI

struct BookmarkMoveView: View {
    private let bookmark: Bookmark

    init(_ bookmark: Bookmark) {
        self.bookmark = bookmark
    }

    var body: some View {
        FolderSelectView(
            canSelect: { $0 != bookmark.folder },
            onSelect: { $0.append(bookmark) },
        )
    }

    private var moveViewForCommon: some View {
        FolderSelectView(
            canSelect: { $0 != bookmark.folder },
            onSelect: { $0.append(bookmark) },
        )
    }

    private var moveViewForDeleted: some View {
        FolderSelectView(
            canSelect: { _ in true },
            onSelect: {
                bookmark.deletedAt = nil
                $0.append(bookmark)
            },
        )
    }
}

#Preview(traits: .sampleData) {
    NavigationStack {
        BookmarkMoveView(Bookmark.example)
    }
}
