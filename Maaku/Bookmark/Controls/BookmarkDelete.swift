import SwiftUI

@Observable class BookmarkDelete {
    struct SoftButton: View {
        private let bookmark: Bookmark

        init(_ bookmark: Bookmark) {
            self.bookmark = bookmark
        }

        var body: some View {
            DeleteButton {
                bookmark.softDelete()
            }
        }
    }

    struct HardButton: View {
        private let bookmark: Bookmark

        init(_ bookmark: Bookmark) {
            self.bookmark = bookmark
        }

        var body: some View {
            DeleteButton {
                bookmark.hardDelete()
            }
        }
    }
}

#Preview {
    BookmarkDelete.SoftButton(.example())
    BookmarkDelete.HardButton(.exampleDeleted())
}
