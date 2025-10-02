import SwiftUI

enum NavigationTarget: Hashable {
    case all
    case unsorted
    case deleted
    case folder(Folder)

    @ViewBuilder func destination() -> some View {
        switch self {
        case .all:
            AllBookmarksPage()
        case .unsorted:
            UnsortedBookmarksPage()
        case .deleted:
            DeletedBookmarksPage()
        case .folder(let f):
            FolderPage(f)
        }
    }
}

extension EnvironmentValues {
    @Entry var navigationStatus: NavigationStatus<NavigationTarget>?
}
