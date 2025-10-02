import SwiftUI

@Observable class BookmarkMove: ModalControl {
    var bookmarkMoved: Bookmark?

    struct Button: View {
        private let bookmark: Bookmark

        @Environment(BookmarkMove.self) private var control

        init(_ bookmark: Bookmark) {
            self.bookmark = bookmark
        }

        var body: some View {
            SwiftUI.Button("Move", systemImage: "folder") {
                control.bookmarkMoved = bookmark
            }
        }
    }

    var setup: some ViewModifier {
        Setup(control: self)
    }

    private struct Setup: ViewModifier {
        @Bindable var control: BookmarkMove

        func body(content: Content) -> some View {
            content.cancellableSheet(item: $control.bookmarkMoved) {
                BookmarkMoveView($0)
            }
        }
    }
}

#Preview(traits: .sampleData) {
    BookmarkMove.Button(Bookmark.example)
        .setupModalControl(BookmarkMove())
}
