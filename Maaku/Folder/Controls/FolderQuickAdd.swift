import SwiftData
import SwiftUI

@Observable class FolderQuickAdd: ModalControl {
    private var isPresented = false

    private var parentAddedTo: Folder?

    private var newFolderName = ""

    struct Button: View {
        private let parent: Folder?

        @Environment(FolderQuickAdd.self) private var control

        init(parent: Folder? = nil) {
            self.parent = parent
        }

        var body: some View {
            SwiftUI.Button("Add Folder", systemImage: "folder.badge.plus") {
                control.newFolderName = ""
                control.parentAddedTo = parent
                control.isPresented = true
            }
        }
    }

    var setup: some ViewModifier {
        Setup(control: self)
    }

    private struct Setup: ViewModifier {
        @Bindable var control: FolderQuickAdd

        @Environment(\.modelContext) private var modelContext

        func body(content: Content) -> some View {
            content.cancellableAlert("New Folder", isPresented: $control.isPresented) {
                TextField("Name", text: $control.newFolderName)

                SwiftUI.Button("Save") {
                    let newFolder = Folder.create(
                        name: control.newFolderName,
                        parent: control.parentAddedTo,
                    )
                    modelContext.insert(newFolder)
                }
                .disabled(control.newFolderName.isEmpty)
            } message: {
                Text("Enter a name for this folder.")
            }
        }
    }
}

#Preview {
    FolderQuickAdd.Button(parent: Folder.example)
        .setupModalControl(FolderQuickAdd())
}
