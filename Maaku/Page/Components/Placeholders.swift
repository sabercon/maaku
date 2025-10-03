import SwiftUI

let noBookmarkPlaceholder = ContentUnavailableView("No Bookmarks", systemImage: "bookmark")

let bugFoundPlaceholder = ContentUnavailableView(
    "BUG FOUND",
    systemImage: "ladybug",
    description: Text("This view is not expected to be seen. 😨"),
)

#Preview {
    noBookmarkPlaceholder
}

#Preview {
    bugFoundPlaceholder
}
