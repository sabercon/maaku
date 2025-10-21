import SwiftUI

enum BookmarkDelete {
    struct Button: View {
        private let bookmarks: [Bookmark]
        private let isEditingAll: Bool
        private let requiresConfirm: Bool

        @State private var isShowingDialog = false

        init(_ bookmark: Bookmark) {
            self.init([bookmark])
        }

        init(_ bookmarks: [Bookmark], isEditingAll: Bool = false, requiresConfirm: Bool = false) {
            self.bookmarks = bookmarks
            self.isEditingAll = isEditingAll
            self.requiresConfirm = requiresConfirm
        }

        var body: some View {
            let title: LocalizedStringKey = isEditingAll ? "Delete All" : "Delete"

            if requiresConfirm {
                DeleteButton(title) { isShowingDialog = true }
                    .confirmationDialog(
                        "These bookmarks will be deleted. This action cannot be undone.",
                        isPresented: $isShowingDialog,
                        titleVisibility: .visible,
                    ) {
                        DeleteButton("Delete ^[\(bookmarks.count) Bookmark](inflect: true)") {
                            delete()
                        }
                    }
            } else {
                DeleteButton(title, action: delete)
            }
        }

        private func delete() {
            for bookmark in bookmarks.reversed() {
                if bookmark.isSoftDeleted {
                    bookmark.hardDelete()
                } else {
                    bookmark.softDelete()
                }
            }
        }
    }
}

#Preview {
    BookmarkDelete.Button(.example())
    BookmarkDelete.Button([.exampleDeleted()], isEditingAll: true, requiresConfirm: true)
}
