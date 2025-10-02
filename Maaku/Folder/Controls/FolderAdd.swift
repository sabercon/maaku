import SwiftUI

@Observable class FolderAdd: ModalControl {
    private var isPresented = false

    private var defaultParentAddedTo: Folder?

    struct Button: View {
        private let defaultParent: Folder?

        @Environment(FolderAdd.self) private var control

        init(defaultParent: Folder? = nil) {
            self.defaultParent = defaultParent
        }

        var body: some View {
            SwiftUI.Button("New Folder", systemImage: "folder.badge.plus") {
                control.defaultParentAddedTo = defaultParent
                control.isPresented = true
            }
        }
    }

    var setup: some ViewModifier {
        Setup(control: self)
    }

    private struct Setup: ViewModifier {
        @Bindable var control: FolderAdd

        func body(content: Content) -> some View {
            content.cancellableSheet(isPresented: $control.isPresented) {
                FolderEditView(defaultParent: control.defaultParentAddedTo)
            }
        }
    }
}

#Preview(traits: .sampleData) {
    FolderAdd.Button(defaultParent: Folder.example)
        .setupModalControl(FolderAdd())
}
