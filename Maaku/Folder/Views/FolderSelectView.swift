import SwiftUI

struct FolderSelectView: View {
    private let canSelect: (Folder?) -> Bool
    private let onSelect: (Folder?) -> Void
    private let folderAdd = FolderAdd()

    @Environment(\.dismiss) private var dismiss

    init(canSelect: @escaping (Folder?) -> Bool, onSelect: @escaping (Folder?) -> Void) {
        self.canSelect = canSelect
        self.onSelect = onSelect
    }

    var body: some View {
        List {
            FolderAdd.Button()
                .foregroundStyle(.tint)

            selectButton(nil)

            FolderGroup(isExpansionStatusReadOnly: true) {
                selectButton($0)
            }
        }
        .navigationInlineTitle("Select a Folder")
        .setupModalControl(folderAdd)
    }

    @ViewBuilder private func selectButton(_ folder: Folder?) -> some View {
        let name = folder?.name ?? "None"
        let symbol = folder == nil ? "folder.badge.questionmark" : "folder"
        let isSelectable = canSelect(folder)

        Button {
            onSelect(folder)
            dismiss()
        } label: {
            if isSelectable {
                Label {
                    Text(name).foregroundStyle(Color.primary)
                } icon: {
                    Image(systemName: symbol).foregroundStyle(.tint)
                }
            } else {
                Label(name, systemImage: symbol)
                    .foregroundStyle(.tertiary)
            }
        }
        .disabled(!isSelectable)
    }
}

struct FolderSelector: View {
    private let titleKey: LocalizedStringKey
    private let canSelect: (Folder?) -> Bool

    @Binding private var selection: Folder?

    init(
        _ titleKey: LocalizedStringKey,
        selection: Binding<Folder?>,
        canSelect: @escaping (Folder?) -> Bool = { _ in true },
    ) {
        self.titleKey = titleKey
        self.canSelect = canSelect
        self._selection = selection
    }

    var body: some View {
        LabeledContent(titleKey, value: selection?.name ?? "")
            .toNavigationLink {
                FolderSelectView(canSelect: canSelect) {
                    selection = $0
                }
            }
    }
}

#Preview(traits: .sampleData) {
    @Previewable @State var folder: Folder?

    NavigationStack {
        Form {
            FolderSelector("Folder", selection: $folder) {
                folder == nil || $0.canAppend(folder!)
            }
        }
    }
}
