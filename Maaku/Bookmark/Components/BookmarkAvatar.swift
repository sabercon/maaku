import SwiftUI

struct BookmarkAvatar: View {
    private let bookmark: Bookmark

    init(_ bookmark: Bookmark) {
        self.bookmark = bookmark
    }

    var body: some View {
        image
            .frame(width: 80, height: 80)
            .clipRect()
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
}

#Preview {
    let _ = Bookmark.example.startRefreshing()

    BookmarkAvatar(Bookmark.example)
    BookmarkAvatar(Bookmark.examples[1])
}
