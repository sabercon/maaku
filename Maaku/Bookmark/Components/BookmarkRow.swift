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
    let _ = Bookmark.examples[0].startRefreshing()
    let _ = Bookmark.examples[1].startRefreshing()

    List(Bookmark.examples) {
        BookmarkRow($0)
    }
}
