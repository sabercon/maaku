import SwiftUI

enum FolderActions {
    @ViewBuilder static func basic(_ folder: Folder) -> some View {
        FolderRename.Button(folder)
        FolderMove.Button(folder)
        FolderDelete.Button(folder)
    }

    @ViewBuilder static func advanced(_ folder: Folder) -> some View {
        FolderQuickAdd.Button(parent: folder)

    }

    @ViewBuilder static func menuRegular(_ folder: Folder) -> some View {
        Section { basic(folder) }
        Section { advanced(folder) }
    }

    @ViewBuilder static func menuCompact(_ folder: Folder) -> some View {
        ControlGroup { basic(folder) }
        Section { advanced(folder) }
    }

    @ViewBuilder static func menu(_ folder: Folder) -> some View {
        #if os(iOS)
            menuCompact(folder)
        #elseif os(macOS)
            menuRegular(folder)
        #endif
    }
}
