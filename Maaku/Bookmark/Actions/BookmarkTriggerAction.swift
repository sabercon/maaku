import SwiftUI

struct BookmarkTriggerAction: ViewModifier {
    private let bookmark: Bookmark

    init(for bookmark: Bookmark) {
        self.bookmark = bookmark
    }

    func body(content: Content) -> some View {
        SafariViewModal.Button(url: bookmark.url) {
            content.contentShape(.buttonBorder)
        }
        .buttonStyle(.plain)
    }
}

#Preview(traits: .controls) {
    List {
        HStack {
            Text("Trigger")
            Spacer()
        }
        .modifier(BookmarkTriggerAction(for: Bookmark.example))
    }
}
