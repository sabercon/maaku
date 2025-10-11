import SwiftUI

struct BookmarkCommonContextMenu: ViewModifier {
    private let bookmark: Bookmark

    init(for bookmark: Bookmark) {
        self.bookmark = bookmark
    }

    func body(content: Content) -> some View {
        content.contextMenu {
            #if os(iOS)
                ControlGroup {
                    BookmarkEdit.Button(bookmark)
                    BookmarkMove.Button(bookmark)
                    BookmarkDelete.SoftButton(bookmark)
                }
            #elseif os(macOS)
                Section {
                    BookmarkEdit.Button(bookmark)
                    BookmarkMove.Button(bookmark)
                    BookmarkDelete.SoftButton(bookmark)
                }
            #endif

            Section {
                Button("Copy Link", systemImage: "document.on.document") {
                    Pasteboard.setString(bookmark.url.absoluteString)
                }

                Link(destination: bookmark.url) {
                    Label("Open In Browser", systemImage: "safari")
                }

                ShareLink(item: bookmark.url) {
                    Label("Share", systemImage: "square.and.arrow.up")
                }
            }

            Section {
                Button("Refresh Metadata", systemImage: "arrow.clockwise") {
                    bookmark.startRefreshing()
                }

                BookmarkDetail.Button(bookmark)
            }
        }
    }
}

struct BookmarkDeletedContextMenu: ViewModifier {
    private let bookmark: Bookmark

    init(for bookmark: Bookmark) {
        self.bookmark = bookmark
    }

    func body(content: Content) -> some View {
        content.contextMenu {
            ControlGroup {
                BookmarkMove.Button(bookmark)
                BookmarkDelete.HardButton(bookmark)
            }
        }
    }
}

#Preview(traits: .controls) {
    Text("Common")
        .modifier(BookmarkCommonContextMenu(for: .example()))

    Text("Trash")
        .modifier(BookmarkDeletedContextMenu(for: .exampleDeleted()))
}
