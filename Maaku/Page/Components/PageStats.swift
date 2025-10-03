import SwiftUI

enum PageStats {
    static func count(bookmarks: Int, folders: Int) -> Text {
        if folders == 0 {
            bookmarkCount(bookmarks)
        } else {
            Text("\(bookmarkCount(bookmarks)) · \(folderCount(folders))")
        }
    }

    static func bookmarkCount(_ bookmarks: Int) -> Text {
        if bookmarks == 0 {
            Text("No Bookmarks")
        } else {
            Text("^[\(bookmarks) Bookmark](inflect: true)")
        }
    }

    static func folderCount(_ folders: Int) -> Text {
        if folders == 0 {
            Text("No Folders")
        } else {
            Text("^[\(folders) Folder](inflect: true)")
        }
    }
}

#Preview {
    PageStats.count(bookmarks: 0, folders: 0)
    PageStats.count(bookmarks: 0, folders: 1)
    PageStats.count(bookmarks: 0, folders: 2)
    PageStats.count(bookmarks: 1, folders: 0)
    PageStats.count(bookmarks: 1, folders: 1)
    PageStats.count(bookmarks: 1, folders: 2)
    PageStats.count(bookmarks: 2, folders: 0)
    PageStats.count(bookmarks: 2, folders: 1)
    PageStats.count(bookmarks: 2, folders: 2)
}
