import SwiftData
import SwiftUI

struct AllBookmarksPage: View {
    @Query(
        filter: #Predicate<Bookmark> { $0.deletedAt == nil },
        sort: \.createdAt,
        order: .reverse,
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
        .navigationTitle("All Bookmarks")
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
        AllBookmarksPage()
    }
}

#Preview("Empty", traits: .controls) {
    NavigationStack {
        AllBookmarksPage()
    }
}
