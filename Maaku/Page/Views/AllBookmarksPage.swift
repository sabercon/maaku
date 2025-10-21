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
                    BookmarkList(bookmarks)
                }
            } else {
                noBookmarkPlaceholder
            }
        }
        .navigationTitle("All")
        .navigationSubtitle(PageStats.bookmarkCount(bookmarks.count))
        .toolbar {
            PageToolbar.addActions(canAddFolder: false)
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
