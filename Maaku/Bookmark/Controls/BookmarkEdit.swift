import SwiftUI

@Observable class BookmarkEdit: ModalControl {
    var bookmarkEdited: Bookmark?

    struct Button: View {
        private let bookmark: Bookmark

        @Environment(BookmarkEdit.self) private var control

        init(_ bookmark: Bookmark) {
            self.bookmark = bookmark
        }

        var body: some View {
            SwiftUI.Button("Edit", systemImage: "pencil") {
                control.bookmarkEdited = bookmark
            }
        }
    }
    
    var setup: some ViewModifier {
        Setup(control: self)
    }

    private struct Setup: ViewModifier {
        @Bindable var control: BookmarkEdit

        func body(content: Content) -> some View {
            content.cancellableSheet(item: $control.bookmarkEdited) {
                BookmarkEditView($0)
            }
        }
    }
}

#Preview(traits: .sampleData) {
    BookmarkEdit.Button(Bookmark.example)
        .setupModalControl(BookmarkEdit())
}
