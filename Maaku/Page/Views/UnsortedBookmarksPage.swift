import SwiftData
import SwiftUI

struct UnsortedBookmarksPage: View {
    @Query(
        filter: #Predicate<Bookmark> { $0.deletedAt == nil && $0.folder == nil },
        sort: \.order,
    )
    private var bookmarks: [Bookmark]

    @State private var selected: Set<PersistentIdentifier> = []

    var body: some View {
        Group {
            if !bookmarks.isEmpty {
                List(selection: $selected) {
                    BookmarkMovableList(bookmarks)
                }
            } else {
                noBookmarkPlaceholder
            }
        }
        .navigationTitle(selected.isEmpty ? "Unsorted" : "\(selected.count) Selected")
        .navigationSubtitle(PageStats.bookmarkCount(bookmarks.count))
        .navigationBarBackButtonHiddenOnEditing()
        .toolbar {
            PageToolbar.addActions(canAddFolder: false)
            #if os(iOS)
                PageToolbar.edit
                PageToolbar.MultiBookmarkActions(bookmarks, selected: selected)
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
