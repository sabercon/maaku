import SwiftUI

@Observable class FolderDelete: ModalControl {
    private var folderDeleted: Folder?

    struct Button: View {
        private let folder: Folder

        @Environment(FolderDelete.self) private var control

        @Environment(\.navigationStatus) private var navigationStatus

        init(_ folder: Folder) {
            self.folder = folder
        }

        var body: some View {
            SwiftUI.Button("Delete", systemImage: "trash", role: .destructive) {
                if folder.canDeleteSafely() {
                    handleDelete(folder: folder, navigationStatus: navigationStatus)
                } else {
                    control.folderDeleted = folder
                }
            }
        }
    }

    var setup: some ViewModifier {
        Setup(control: self)
    }

    private struct Setup: ViewModifier {
        @Bindable var control: FolderDelete

        @Environment(\.navigationStatus) private var navigationStatus

        func body(content: Content) -> some View {
            content.cancellableAlert("Delete Folder?", item: $control.folderDeleted) { folder in
                SwiftUI.Button(role: .destructive) {
                    handleDelete(folder: folder, navigationStatus: navigationStatus)
                }
            } message: { _ in
                Text("All bookmarks and any subfolders will be deleted.")
            }
        }
    }

    private static func handleDelete(
        folder: Folder, navigationStatus: NavigationStatus<NavigationTarget>?
    ) {
        folder.hardDelete()
        navigationStatus?.resetTarget(from: .folder(folder), to: .all)
    }
}

#Preview {
    // Trigger the init of bookmark examples
    let _ = Bookmark.examples

    FolderDelete.Button(Folder.examples[0])
        .setupModalControl(FolderDelete())
}
