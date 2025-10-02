import SwiftUI

@Observable class BookmarkDetail: ModalControl {
    var bookmarkPresented: Bookmark?

    struct Button: View {
        private let bookmark: Bookmark

        @Environment(BookmarkDetail.self) private var control

        init(_ bookmark: Bookmark) {
            self.bookmark = bookmark
        }

        var body: some View {
            SwiftUI.Button("Show Detail", systemImage: "info.circle") {
                control.bookmarkPresented = bookmark
            }
        }
    }

    var setup: some ViewModifier {
        Setup(control: self)
    }

    private struct Setup: ViewModifier {
        @Bindable var control: BookmarkDetail

        func body(content: Content) -> some View {
            content.cancellableSheet(item: $control.bookmarkPresented) {
                BookmarkDetailView($0)
            }
        }
    }
}

#Preview {
    BookmarkDetail.Button(Bookmark.example)
        .setupModalControl(BookmarkDetail())
}
