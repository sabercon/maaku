import SwiftUI

struct FolderPage: View {
    private let folder: Folder

    @Environment(\.windowHorizontalSizeClass) private var windowHorizontalSizeClass

    init(_ folder: Folder) {
        self.folder = folder
    }

    var body: some View {
        Group {
            if isSubFoldersShowing || !folder.isEmpty {
                list
            } else {
                noBookmarkPlaceholder
            }
        }
        .navigationTitle(folder.name)
        .toolbar { topBar }
        .toolbar { bottomBar }
    }

    private var list: some View {
        List {
            if isSubFoldersShowing {
                FolderSection(root: folder)

                Section("Bookmarks") {
                    bookmarkList
                }
            } else {
                bookmarkList
            }
        }
        .listStyle(.sidebar)
        .headerProminence(.increased)
    }

    private var bookmarkList: some View {
        let bookmarks = folder.sortedBookmarks

        return BookmarkCommonList(bookmarks)
            .onMove { indices, target in
                var lastOrder = target == 0 ? Order.min : bookmarks[target - 1].order
                for i in indices {
                    bookmarks[i].order = lastOrder + 1
                    lastOrder = bookmarks[i].order
                }
                for i in target..<bookmarks.count {
                    if indices.contains(i) {
                        continue
                    }
                    if bookmarks[i].order > lastOrder {
                        break
                    }
                    bookmarks[i].order = lastOrder + 1
                    lastOrder = bookmarks[i].order
                }
            }
    }

    @ToolbarContentBuilder private var topBar: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            EditButton()
        }

        ToolbarItemGroup(placement: .topBarTrailing) {
            Menu("Actions", systemImage: "ellipsis") {
                FolderRename.Button(folder)
                FolderMove.Button(folder)
                FolderQuickAdd.Button(parent: folder)
            }
        }
    }

    @ToolbarContentBuilder private var bottomBar: some ToolbarContent {
        ToolbarItem(placement: .status) {
            PageStats(
                bookmarkCount: folder.bookmarks.count,
                folderCount: isSubFoldersShowing ? folder.descendentCount : 0,
            )
        }

        ToolbarItemGroup(placement: .bottomBar) {
            Spacer()
            BookmarkAdd.Button(defaultFolder: folder)
        }
    }

    private var isSubFoldersShowing: Bool {
        windowHorizontalSizeClass != .regular && !folder.isLeaf
    }
}

#Preview(traits: .controls, .sampleData) {
    NavigationStack {
        FolderPage(Folder.example)
            .environment(\.windowHorizontalSizeClass, .compact)
    }
}

#Preview("Sidebar", traits: .controls, .sampleData) {
    NavigationStack {
        FolderPage(Folder.example)
            .environment(\.windowHorizontalSizeClass, .regular)
    }
}

#Preview("Empty", traits: .controls, .sampleData) {
    NavigationStack {
        FolderPage(Folder.examples[1])
    }
}
