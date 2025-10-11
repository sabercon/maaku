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
        .toolbar { actions }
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

    @ToolbarContentBuilder private var actions: some ToolbarContent {
        #if os(iOS)
            ToolbarItemGroup(placement: .bottomBar) {
                Spacer()
                BookmarkAdd.Button(defaultFolder: folder)
            }
        #endif

        ToolbarItem(placement: .primaryAction) {
            #if os(iOS)
                EditButton()
            #elseif os(macOS)
                BookmarkAdd.Button(defaultFolder: folder)
            #endif
        }

        ToolbarItemGroup(placement: .secondaryAction) {
            FolderRename.Button(folder)
            FolderMove.Button(folder)
            FolderQuickAdd.Button(parent: folder)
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
