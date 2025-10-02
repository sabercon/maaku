import SwiftData
import SwiftUI

struct FolderGroup<Label: View>: View {
    private let containerKey: String
    private let isExpansionStatusReadOnly: Bool
    private let label: (Folder) -> Label

    @Query private var folders: [Folder]

    init(
        root: Folder? = nil,
        isExpansionStatusReadOnly: Bool = false,
        @ViewBuilder label: @escaping (Folder) -> Label,
    ) {
        self.containerKey = root?.key ?? "ROOT"
        self.isExpansionStatusReadOnly = isExpansionStatusReadOnly
        self.label = label

        self._folders = Query(filter: Folder.childrenPredicate(parent: root), sort: \.order)
    }

    var body: some View {
        ForEach(folders) { folder in
            FolderTree(
                root: folder,
                in: containerKey,
                isExpansionStatusReadOnly: isExpansionStatusReadOnly,
                label: label,
            )
        }
    }
}

struct FolderTree<Label: View>: View {
    private let root: Folder
    private let containerKey: String
    private let isExpansionStatusReadOnly: Bool
    private let label: (Folder) -> Label

    @ExpansionStatus private var expansionStatus: Bool

    init(
        root: Folder,
        in containerKey: String,
        isExpansionStatusReadOnly: Bool,
        @ViewBuilder label: @escaping (Folder) -> Label,
    ) {
        self.root = root
        self.containerKey = containerKey
        self.isExpansionStatusReadOnly = isExpansionStatusReadOnly
        self.label = label

        self._expansionStatus = ExpansionStatus(
            "\(containerKey):\(root.key)",
            readOnly: isExpansionStatusReadOnly,
        )
    }

    var body: some View {
        if root.isLeaf {
            label(root)
        } else {
            DisclosureGroup(isExpanded: $expansionStatus) {
                ForEach(root.sortedChildren) { folder in
                    FolderTree(
                        root: folder,
                        in: containerKey,
                        isExpansionStatusReadOnly: isExpansionStatusReadOnly,
                        label: label,
                    )
                }
            } label: {
                label(root)
            }

        }
    }
}

#Preview(traits: .sampleData) {
    List {
        FolderGroup(root: Folder.example) {
            Label($0.name, systemImage: "folder")
        }
    }
}
