import SwiftData
import SwiftUI

struct FolderPage: View {
    private let folder: Folder

    @Environment(\.windowHorizontalSizeClass) private var windowHorizontalSizeClass

    init(_ folder: Folder) {
        self.folder = folder
    }

    var body: some View {
        Group {
            if isSubFoldersShowing {
                fullList
            } else if isBookmarksShowing {
                List { BookmarkMovableList(folder.sortedBookmarks) }
            } else {
                noBookmarkPlaceholder
            }
        }
        .navigationTitle(folder.name)
        .navigationSubtitle(PageStats.bookmarkCount(folder.bookmarkCount))
        .toolbar { topBar }
        .toolbar { bottomBar }
    }

    @ViewBuilder private var fullList: some View {
        List {
            FolderSection(root: folder)

            if isBookmarksShowing {
                Section("Bookmarks") {
                    BookmarkMovableList(folder.sortedBookmarks)
                }
            }
        }
        .listStyle(.sidebar)
        .headerProminence(.increased)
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
        ToolbarItemGroup(placement: .bottomBar) {
            Spacer()
            BookmarkAdd.Button(defaultFolder: folder)
        }
    }

    private var isSubFoldersShowing: Bool {
        windowHorizontalSizeClass != .regular && !folder.isLeaf
    }

    private var isBookmarksShowing: Bool {
        !folder.isEmpty
    }
}

#Preview(traits: .controls, .sampleData) {
    @Previewable @Query var folders: [Folder]

    let folder = folders.first { !$0.isLeaf && !$0.isEmpty }!

    NavigationStack {
        FolderPage(folder)
            .environment(\.windowHorizontalSizeClass, .compact)
    }
}

#Preview("Sidebar", traits: .controls) {
    NavigationStack {
        FolderPage(.exampleRootWithBookmarks())
            .environment(\.windowHorizontalSizeClass, .regular)
    }
}

#Preview("Empty", traits: .controls) {
    NavigationStack {
        FolderPage(.exampleLeaf())
    }
}
