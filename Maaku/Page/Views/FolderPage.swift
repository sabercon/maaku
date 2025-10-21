import SwiftData
import SwiftUI

struct FolderPage: View {
    private let folder: Folder

    @State private var selected: Set<PersistentIdentifier> = []

    @Environment(\.windowHorizontalSizeClass) private var windowHorizontalSizeClass

    init(_ folder: Folder) {
        self.folder = folder
    }

    var body: some View {
        Group {
            if isSubFoldersShowing {
                fullList
            } else if isBookmarksShowing {
                List(selection: $selected) {
                    BookmarkMovableList(folder.sortedBookmarks)
                }
            } else {
                noBookmarkPlaceholder
            }
        }
        .navigationTitle(selected.isEmpty ? folder.name : "\(selected.count) Selected")
        .navigationSubtitle(
            PageStats.count(
                bookmarks: folder.bookmarkCount,
                folders: isSubFoldersShowing ? folder.descendentCount : 0,
            )
        )
        .navigationBarBackButtonHiddenOnEditing()
        .toolbar {
            PageToolbar.addActions(canAddFolder: false)
            #if os(iOS)
                PageToolbar.edit
                PageToolbar.folderActions(folder)
                PageToolbar.MultiBookmarkActions(folder.sortedBookmarks, selected: selected)
            #endif
        }
    }

    @ViewBuilder private var fullList: some View {
        List(selection: $selected) {
            FolderSection(root: folder)
                .selectionDisabled()

            if isBookmarksShowing {
                Section("Bookmarks") {
                    BookmarkMovableList(folder.sortedBookmarks)
                }
            }
        }
        .listStyle(.sidebar)
        .headerProminence(.increased)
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
