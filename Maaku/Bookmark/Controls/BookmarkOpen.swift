import SwiftUI

enum BookmarkOpen {
    struct Button<Label: View>: View {
        private let bookmark: Bookmark
        private let label: Label

        init(_ bookmark: Bookmark, @ViewBuilder label: (Bookmark) -> Label) {
            self.bookmark = bookmark
            self.label = label(bookmark)
        }

        var body: some View {
            SafariModal.Button(destination: bookmark.url) {
                label.contentShape(.buttonBorder)
            }
            .buttonStyle(.plain)
            .onHoverHighlighted()
        }
    }
}

#Preview {
    BookmarkOpen.Button(.example()) { _ in
        Text("OPEN")
    }
    .setupModalControl(SafariModal())
}
