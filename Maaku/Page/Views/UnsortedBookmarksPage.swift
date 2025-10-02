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
                    BookmarkCommonList(bookmarks)
                }
            } else {
                noBookmarkPlaceholder
            }
        }
        .navigationTitle("Unsorted Bookmarks")
        .toolbar { bottomBar }
    }

    @ToolbarContentBuilder private var bottomBar: some ToolbarContent {
        ToolbarItem(placement: .status) {
            PageStats(bookmarkCount: bookmarks.count)
        }

        ToolbarItemGroup(placement: .bottomBar) {
            Spacer()
            BookmarkAdd.Button()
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
