import SwiftUI

struct BookmarkRow: View {
    private let bookmark: Bookmark

    init(_ bookmark: Bookmark) {
        self.bookmark = bookmark
    }

    var body: some View {
        HStack {
            BookmarkAvatar(bookmark)
            VStack(alignment: .leading) {
                header
                content
            }
        }
        #if os(macOS)
            .padding(8)
        #endif
    }

    private var header: some View {
        HStack {
            Text(bookmark.host)
            Spacer()
            Text(bookmark.createdAt, style: .date)
        }
        .lineLimit(1)
        .font(.caption)
        .foregroundStyle(.secondary)
    }

    private var content: some View {
        VStack(alignment: .leading) {
            Text(bookmark.subject)
                .lineLimit(2)
                .font(.headline)
                .foregroundStyle(.primary)
            Text(bookmark.body)
                .lineLimit(2)
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    List {
        BookmarkRow(.example())
        BookmarkRow(.exampleRefreshed())
        BookmarkRow(.exampleDeleted())
    }
}
