import SwiftUI

@Observable class FolderMove: ModalControl {
    private var folderMoved: Folder?

    struct Button: View {
        private let folder: Folder

        @Environment(FolderMove.self) private var control

        init(_ folder: Folder) {
            self.folder = folder
        }

        var body: some View {
            SwiftUI.Button("Move", systemImage: "folder") {
                control.folderMoved = folder
            }
        }
    }

    var setup: some ViewModifier {
        Setup(control: self)
    }

    private struct Setup: ViewModifier {
        @Bindable var control: FolderMove

        func body(content: Content) -> some View {
            content.cancellableSheet(item: $control.folderMoved) {
                FolderMoveView($0)
            }
        }
    }
}

#Preview(traits: .sampleData) {
    FolderMove.Button(Folder.example)
        .setupModalControl(FolderMove())
}
