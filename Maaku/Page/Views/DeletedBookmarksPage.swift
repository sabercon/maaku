import SwiftData
import SwiftUI

struct DeletedBookmarksPage: View {
    @Query(
        filter: #Predicate<Bookmark> { $0.deletedAt != nil },
        sort: \.deletedAt,
        order: .reverse,
    )
    private var bookmarks: [Bookmark]

    @State private var selected: Set<PersistentIdentifier> = []

    var body: some View {
        Group {
            if !bookmarks.isEmpty {
                List(selection: $selected) {
                    BookmarkList(bookmarks)
                }
            } else {
                noBookmarkPlaceholder
            }
        }
        .navigationTitle(selected.isEmpty ? "Recently Deleted" : "\(selected.count) Selected")
        .navigationSubtitle(PageStats.bookmarkCount(bookmarks.count))
        .navigationBarBackButtonHiddenOnEditing()
        #if os(iOS)
            .toolbar {
                PageToolbar.edit
                PageToolbar.MultiBookmarkActions(
                    bookmarks, selected: selected, requiresConfirm: true
                )
            }
        #endif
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
