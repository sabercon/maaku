import SwiftUI

@Observable class BookmarkMove: ModalControl {
    private var isPresented = false
    private var bookmarksMoved: [Bookmark]?

    struct Button: View {
        private let bookmarks: [Bookmark]
        private let isEditingAll: Bool

        @Environment(BookmarkMove.self) private var control

        init(_ bookmark: Bookmark) {
            self.init([bookmark])
        }

        init(_ bookmarks: [Bookmark], isEditingAll: Bool = false) {
            self.bookmarks = bookmarks
            self.isEditingAll = isEditingAll
        }

        var body: some View {
            let title: LocalizedStringKey = isEditingAll ? "Move All" : "Move"

            SwiftUI.Button(title, systemImage: "folder") {
                control.bookmarksMoved = bookmarks
                control.isPresented = true
            }
        }
    }

    var setup: some ViewModifier {
        Setup(control: self)
    }

    private struct Setup: ViewModifier {
        @Bindable var control: BookmarkMove

        func body(content: Content) -> some View {
            content.cancellableSheet(isPresented: $control.isPresented) {
                BookmarkMoveView(control.bookmarksMoved ?? [])
            }
        }
    }
}

#Preview {
    BookmarkMove.Button(.example())
        .setupModalControl(BookmarkMove())
}
