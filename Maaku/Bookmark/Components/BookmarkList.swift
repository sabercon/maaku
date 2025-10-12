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

struct BookmarkMovableList: View, DynamicViewContent {
    let data: [Bookmark]

    init(_ bookmarks: [Bookmark]) {
        self.data = bookmarks
    }

    var body: some View {
        BookmarkCommonList(data)
            .onMove { indices, target in
                var lastOrder = target == 0 ? Order.min : data[target - 1].order
                for i in indices {
                    data[i].order = lastOrder + 1
                    lastOrder = data[i].order
                }
                for i in target..<data.count {
                    if indices.contains(i) {
                        continue
                    }
                    if data[i].order > lastOrder {
                        break
                    }
                    data[i].order = lastOrder + 1
                    lastOrder = data[i].order
                }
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
                .modifier(BookmarkTriggerAction(for: $0))
                .modifier(BookmarkDeletedContextMenu(for: $0))
                .modifier(BookmarkDeletedSwipeActions(for: $0))
        }
    }
}

#Preview("Common", traits: .controls) {
    List {
        BookmarkCommonList(Bookmark.examples())
    }
}

#Preview("Movable", traits: .controls) {
    List {
        BookmarkMovableList(Bookmark.examplesRefreshed())
    }
}

#Preview("Trash", traits: .controls) {
    List {
        BookmarkTrashList(Bookmark.examplesDeleted())
    }
}
