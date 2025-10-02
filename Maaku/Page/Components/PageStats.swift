import SwiftUI

struct PageStats: View {
    private let bookmarkCount: Int
    private let folderCount: Int

    init(bookmarkCount: Int = 0, folderCount: Int = 0) {
        self.bookmarkCount = bookmarkCount
        self.folderCount = folderCount
    }

    var body: some View {
        Group {
            if folderCount == 0 {
                bookmarkStats
            } else {
                Text("\(bookmarkStats) · \(folderStats)")
            }
        }
        .font(.footnote)
    }

    private var bookmarkStats: Text {
        if bookmarkCount == 0 {
            Text("No Bookmarks")
        } else {
            Text("^[\(bookmarkCount) Bookmark](inflect: true)")
        }
    }

    private var folderStats: Text {
        if folderCount == 0 {
            Text("No Folders")
        } else {
            Text("^[\(folderCount) Folder](inflect: true)")
        }
    }
}

#Preview {
    PageStats(bookmarkCount: 0, folderCount: 0)
    PageStats(bookmarkCount: 0, folderCount: 1)
    PageStats(bookmarkCount: 0, folderCount: 2)
    PageStats(bookmarkCount: 1, folderCount: 0)
    PageStats(bookmarkCount: 1, folderCount: 1)
    PageStats(bookmarkCount: 1, folderCount: 2)
    PageStats(bookmarkCount: 2, folderCount: 0)
    PageStats(bookmarkCount: 2, folderCount: 1)
    PageStats(bookmarkCount: 2, folderCount: 2)
}
