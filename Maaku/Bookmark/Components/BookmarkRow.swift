import SwiftUI

struct BookmarkRow: View {
    private let bookmark: Bookmark

    init(_ bookmark: Bookmark) {
        self.bookmark = bookmark
    }

    var body: some View {
        HStack {
            image
                .frame(width: 80, height: 80)
                .clipRect()

            VStack(alignment: .leading) {
                header
                content
            }
        }
        #if os(macOS)
            .padding(8)
        #endif
    }

    @ViewBuilder private var image: some View {
        if let data = bookmark.pic, let image = Image(data: data) {
            image.resizedToFill()
        } else {
            Image(systemName: "photo.badge.exclamationmark")
                .resizedToFit()
                .padding()
                .foregroundStyle(.tint)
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
    List {
        BookmarkRow(.example())
        BookmarkRow(.exampleRefreshed())
        BookmarkRow(.exampleDeleted())
    }
}
