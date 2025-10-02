import SwiftUI

struct BookmarkCommonSwipeActions: ViewModifier {
    private let bookmark: Bookmark

    init(for bookmark: Bookmark) {
        self.bookmark = bookmark
    }

    func body(content: Content) -> some View {
        content.swipeActions {
            BookmarkDelete.SoftButton(bookmark)
            BookmarkMove.Button(bookmark)
                .tint(.indigo)
            BookmarkEdit.Button(bookmark)
                .tint(.blue)
        }
    }
}

struct BookmarkDeletedSwipeActions: ViewModifier {
    private let bookmark: Bookmark

    init(for bookmark: Bookmark) {
        self.bookmark = bookmark
    }

    func body(content: Content) -> some View {
        content.swipeActions {
            BookmarkDelete.HardButton(bookmark)
            BookmarkMove.Button(bookmark)
                .tint(.indigo)
        }
    }
}

#Preview(traits: .controls) {
    List {
        Text("Common")
            .modifier(BookmarkCommonSwipeActions(for: Bookmark.example))

        Text("Trash")
            .modifier(BookmarkDeletedSwipeActions(for: Bookmark.example))
    }
}
