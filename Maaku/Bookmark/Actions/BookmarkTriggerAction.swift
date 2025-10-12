import SwiftUI

struct BookmarkTriggerAction: ViewModifier {
    private let bookmark: Bookmark

    init(for bookmark: Bookmark) {
        self.bookmark = bookmark
    }

    func body(content: Content) -> some View {
        SafariModal.Button(destination: bookmark.url) {
            content
                .contentShape(.buttonBorder)
        }
        .buttonStyle(.plain)
        .onHoverHighlighted()
    }
}

#Preview(traits: .controls) {
    List {
        HStack {
            Text("Trigger")
            Spacer()
        }
        .modifier(BookmarkTriggerAction(for: .example()))
    }
}
