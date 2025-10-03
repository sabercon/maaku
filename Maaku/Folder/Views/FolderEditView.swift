import SwiftData
import SwiftUI

struct FolderEditView: View {
    private let folder: Folder?

    @State private var newName: String
    @State private var newParent: Optional<Folder>

    @Environment(\.modelContext) private var modelContext

    init(_ folder: Folder? = nil, defaultParent: Folder? = nil) {
        self.folder = folder
        self.newName = folder?.name ?? "New Folder"
        self.newParent = folder?.parent ?? defaultParent
    }

    var body: some View {
        Form {
            Section {
                TextField("Name", text: $newName)
                    .defaultFocused()
                    .defaultAllSelected()
            }

            FolderSelector("Parent", selection: $newParent) {
                folder == nil || $0.canAppend(folder!)
            }
        }
        .listSectionSpacing(.compact)
        .navigationInlineTitle(folder == nil ? "New Folder" : "Edit Folder")
        .toolbar {
            ToolbarConfirmButton(disabled: newName.isEmpty) {
                upsert()
            }
        }
    }

    private func upsert() {
        if let folder {
            folder.update(name: .to(newName), parent: .to(newParent))
        } else {
            let newFolder = Folder.create(name: newName, parent: newParent)
            modelContext.insert(newFolder)
        }
    }
}

#Preview("Add", traits: .sampleData) {
    NavigationStack {
        FolderEditView()
    }
}

#Preview("Edit", traits: .sampleData) {
    NavigationStack {
        FolderEditView(.exampleRoot())
    }
}
