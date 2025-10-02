import SwiftUI

struct BookmarkCommonList: View, DynamicViewContent {
    let data: [Bookmark]

    init(_ bookmarks: [Bookmark]) {
        self.data = bookmarks
    }

    var body: some View {
        ForEach(data) {
            BookmarkRow($0)
                .modifier(BookmarkTriggerAction(for: $0))
                .modifier(BookmarkCommonContextMenu(for: $0))
                .modifier(BookmarkCommonSwipeActions(for: $0))
        }
    }
}

struct BookmarkTrashList: View, DynamicViewContent {
    let data: [Bookmark]

    init(_ bookmarks: [Bookmark]) {
        self.data = bookmarks
    }

    var body: some View {
        ForEach(data) {
            BookmarkRow($0)
                .modifier(BookmarkDeletedContextMenu(for: $0))
                .modifier(BookmarkDeletedSwipeActions(for: $0))
        }
    }
}

#Preview("Common", traits: .controls) {
    List {
        BookmarkCommonList(Bookmark.examples)
    }
}

#Preview("Trash", traits: .controls) {
    List {
        BookmarkTrashList(Bookmark.examples)
    }
}
