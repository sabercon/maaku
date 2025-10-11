import SwiftData
import SwiftUI

struct UnsortedBookmarksPage: View {
    @Query(
        filter: #Predicate<Bookmark> { $0.deletedAt == nil && $0.folder == nil },
        sort: \.order,
    )
    private var bookmarks: [Bookmark]

    var body: some View {
        Group {
            if !bookmarks.isEmpty {
                List {
                    BookmarkMovableList(bookmarks)
                }
            } else {
                noBookmarkPlaceholder
            }
        }
        .navigationTitle("Unsorted")
        .navigationSubtitle(PageStats.bookmarkCount(bookmarks.count))
        .toolbar { actions }
    }

    @ToolbarContentBuilder private var actions: some ToolbarContent {
        #if os(iOS)
            ToolbarItemGroup(placement: .bottomBar) {
                Spacer()
                BookmarkAdd.Button()
            }
        #endif

        ToolbarItem(placement: .primaryAction) {
            #if os(iOS)
                EditButton()
            #elseif os(macOS)
                BookmarkAdd.Button()
            #endif
        }
    }
}

#Preview(traits: .controls, .sampleData) {
    NavigationStack {
        UnsortedBookmarksPage()
    }
}

#Preview("Empty", traits: .controls) {
    NavigationStack {
        UnsortedBookmarksPage()
    }
}
