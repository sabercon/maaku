import SwiftUI

@Observable class FolderRename: ModalControl {
    private var folderRenamed: Folder?

    private var newName = ""

    struct Button: View {
        private let folder: Folder

        @Environment(FolderRename.self) private var control

        init(_ folder: Folder) {
            self.folder = folder
        }

        var body: some View {
            RenameButton()
                #if os(iOS)
                    .renameAction {
                        control.newName = folder.name
                        control.folderRenamed = folder
                    }
                #endif
        }
    }

    var setup: some ViewModifier {
        Setup(control: self)
    }

    private struct Setup: ViewModifier {
        @Bindable var control: FolderRename

        func body(content: Content) -> some View {
            content.cancellableAlert("Rename Folder", item: $control.folderRenamed) { folder in
                TextField("Name", text: $control.newName)
                    .defaultAllSelected()

                SwiftUI.Button("Save") {
                    folder.update(name: .to(control.newName))
                }
                .disabled(control.newName.isEmpty)
            }
        }
    }
}

#Preview {
    FolderRename.Button(.exampleRoot())
        .setupModalControl(FolderRename())
}
