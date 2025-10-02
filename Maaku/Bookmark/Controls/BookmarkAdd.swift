import SwiftUI

@Observable class BookmarkAdd: ModalControl {
    private var isPresented = false

    private var defaultFolderAddedTo: Folder?

    struct Button: View {
        private let defaultFolder: Folder?

        @Environment(BookmarkAdd.self) private var control

        init(defaultFolder: Folder? = nil) {
            self.defaultFolder = defaultFolder
        }

        var body: some View {
            SwiftUI.Button("New Bookmark", systemImage: "link.badge.plus") {
                control.defaultFolderAddedTo = defaultFolder
                control.isPresented = true
            }
        }
    }

    var setup: some ViewModifier {
        Setup(control: self)
    }

    private struct Setup: ViewModifier {
        @Bindable var control: BookmarkAdd

        func body(content: Content) -> some View {
            content.cancellableSheet(isPresented: $control.isPresented) {
                BookmarkEditView(defaultFolder: control.defaultFolderAddedTo)
            }
        }
    }
}

#Preview(traits: .sampleData) {
    BookmarkAdd.Button(defaultFolder: Folder.example)
        .setupModalControl(BookmarkAdd())
}
