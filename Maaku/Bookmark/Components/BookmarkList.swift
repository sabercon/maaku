import SwiftUI

struct BookmarkList: View, DynamicViewContent {
    let data: [Bookmark]

    init(_ bookmarks: [Bookmark]) {
        self.data = bookmarks
    }

    var body: some View {
        ForEach(data) {
            row($0)
        }
    }

    private func row(_ bookmark: Bookmark) -> some View {
        BookmarkOpen.Button(bookmark) {
            BookmarkRow($0)
        }
        .contextMenu { BookmarkActions.menu(bookmark) }
        .swipeActions { BookmarkActions.basicColored(bookmark) }
    }
}

struct BookmarkMovableList: View, DynamicViewContent {
    let data: [Bookmark]

    init(_ bookmarks: [Bookmark]) {
        self.data = bookmarks
    }

    var body: some View {
        BookmarkList(data)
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

#Preview(traits: .controls) {
    List {
        BookmarkList(Bookmark.examples())
    }
}

#Preview("Deleted", traits: .controls) {
    List {
        BookmarkList(Bookmark.examplesDeleted())
    }
}

#Preview("Movable", traits: .controls) {
    List {
        BookmarkMovableList(Bookmark.examplesRefreshed())
    }
}
