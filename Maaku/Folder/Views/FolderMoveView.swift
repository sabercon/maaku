import SwiftUI

struct FolderMoveView: View {
    private let folder: Folder

    init(_ folder: Folder) {
        self.folder = folder
    }

    var body: some View {
        FolderSelectView(
            canSelect: { $0 != folder.parent && $0.canAppend(folder) },
            onSelect: { $0.append(folder) },
        )
    }
}

#Preview(traits: .sampleData) {
    NavigationStack {
        FolderMoveView(.exampleLeaf())
    }
}
