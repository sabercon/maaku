import SwiftUI

enum BookmarkActions {
    @ViewBuilder static func basic(_ bookmark: Bookmark) -> some View {
        if bookmark.isSoftDeleted {
            BookmarkMove.Button(bookmark)
            BookmarkDelete.HardButton(bookmark)
        } else {
            BookmarkEdit.Button(bookmark)
            BookmarkMove.Button(bookmark)
            BookmarkDelete.SoftButton(bookmark)
        }
    }

    @ViewBuilder static func external(_ bookmark: Bookmark) -> some View {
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

    @ViewBuilder static func advanced(_ bookmark: Bookmark) -> some View {
        Button("Refresh Metadata", systemImage: "arrow.clockwise") {
            bookmark.startRefreshing()
        }

        BookmarkDetail.Button(bookmark)
    }

    @ViewBuilder static func basicColored(_ bookmark: Bookmark) -> some View {
        if bookmark.isSoftDeleted {
            BookmarkDelete.HardButton(bookmark)
            BookmarkMove.Button(bookmark)
                .tint(.indigo)
        } else {
            BookmarkDelete.SoftButton(bookmark)
            BookmarkMove.Button(bookmark)
                .tint(.indigo)
            BookmarkEdit.Button(bookmark)
                .tint(.blue)
        }
    }

    @ViewBuilder static func menuRegular(_ bookmark: Bookmark) -> some View {
        if bookmark.isSoftDeleted {
            Section { basic(bookmark) }
        } else {
            Section { basic(bookmark) }
            Section { external(bookmark) }
            Section { advanced(bookmark) }
        }
    }

    @ViewBuilder static func menuCompact(_ bookmark: Bookmark) -> some View {
        if bookmark.isSoftDeleted {
            ControlGroup { basic(bookmark) }
        } else {
            ControlGroup { basic(bookmark) }
            Section { external(bookmark) }
            Section { advanced(bookmark) }
        }
    }

    @ViewBuilder static func menu(_ bookmark: Bookmark) -> some View {
        #if os(iOS)
            menuCompact(bookmark)
        #elseif os(macOS)
            menuRegular(bookmark)
        #endif
    }
}
