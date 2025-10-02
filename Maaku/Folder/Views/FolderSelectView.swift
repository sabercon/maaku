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
        .listStyle(.insetGrouped)
        .navigationInlineTitle("Select a Folder")
        .setupModalControl(folderAdd)
    }

    private func selectButton(_ folder: Folder?) -> some View {
        let name = folder?.name ?? "None"
        let symbol = folder == nil ? "folder.badge.questionmark" : "folder"

        return Button(name, systemImage: symbol) {
            onSelect(folder)
            dismiss()
        }
        .disabled(!canSelect(folder))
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
                $0.canAppend(Folder.example)
            }
        }
    }
}
