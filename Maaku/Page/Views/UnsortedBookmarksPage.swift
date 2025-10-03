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
        .toolbar { topBar }
        .toolbar { bottomBar }
    }

    @ToolbarContentBuilder private var topBar: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            EditButton()
        }
    }

    @ToolbarContentBuilder private var bottomBar: some ToolbarContent {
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
