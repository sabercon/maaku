import SwiftData
import SwiftUI

struct DeletedBookmarksPage: View {
    @Query(
        filter: #Predicate<Bookmark> { $0.deletedAt != nil },
        sort: \.deletedAt,
        order: .reverse,
    )
    private var bookmarks: [Bookmark]

    var body: some View {
        Group {
            if !bookmarks.isEmpty {
                List {
                    BookmarkTrashList(bookmarks)
                }
            } else {
                noBookmarkPlaceholder
            }
        }
        .navigationTitle("Recently Deleted")
        .navigationSubtitle(PageStats.bookmarkCount(bookmarks.count))
    }
}

#Preview(traits: .controls, .sampleData) {
    NavigationStack {
        DeletedBookmarksPage()
    }
}

#Preview("Empty", traits: .controls) {
    NavigationStack {
        DeletedBookmarksPage()
    }
}
