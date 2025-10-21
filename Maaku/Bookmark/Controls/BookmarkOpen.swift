import SwiftUI

enum BookmarkOpen {
    struct Button<Label: View>: View {
        private let bookmark: Bookmark
        private let label: Label

        @IsEditing private var isEditing

        init(_ bookmark: Bookmark, @ViewBuilder label: (Bookmark) -> Label) {
            self.bookmark = bookmark
            self.label = label(bookmark)
        }

        var body: some View {
            if isEditing {
                label
            } else {
                SafariModal.Button(destination: bookmark.url) {
                    label.contentShape(.buttonBorder)
                }
                .buttonStyle(.plain)
                .onHoverHighlighted()
            }
        }
    }
}

#Preview {
    BookmarkOpen.Button(.example()) { _ in
        Text("OPEN")
    }
    .setupModalControl(SafariModal())
}
