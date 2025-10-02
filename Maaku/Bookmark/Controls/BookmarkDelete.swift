import SwiftUI

@Observable class BookmarkDelete {
    struct SoftButton: View {
        private let bookmark: Bookmark

        init(_ bookmark: Bookmark) {
            self.bookmark = bookmark
        }

        var body: some View {
            Button("Delete", systemImage: "trash", role: .destructive) {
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
            Button("Delete", systemImage: "trash", role: .destructive) {
                bookmark.hardDelete()
            }
        }
    }
}

#Preview {
    BookmarkDelete.SoftButton(Bookmark.example)
    BookmarkDelete.HardButton(Bookmark.example)
}
