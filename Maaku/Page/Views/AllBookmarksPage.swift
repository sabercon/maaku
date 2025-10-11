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
        .navigationTitle("All")
        .navigationSubtitle(PageStats.bookmarkCount(bookmarks.count))
        .toolbar { actions }
    }

    @ToolbarContentBuilder private var actions: some ToolbarContent {
        #if os(iOS)
            ToolbarItemGroup(placement: .bottomBar) {
                Spacer()
                BookmarkAdd.Button()
            }
        #elseif os(macOS)
            ToolbarItemGroup(placement: .primaryAction) {
                BookmarkAdd.Button()
            }
        #endif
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
