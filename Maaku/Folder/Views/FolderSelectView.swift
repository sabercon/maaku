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
            addButton()

            selectButton(nil)

            FolderGroup(isExpansionStatusReadOnly: true) {
                selectButton($0)
            }
        }
        .macOSList()
        .navigationInlineTitle("Select a Folder")
        .setupModalControl(folderAdd)
    }

    private func addButton() -> some View {
        FolderAdd.Button()
            .macOSListRow()
            #if os(macOS)
                .buttonStyle(.link)
            #endif
    }

    @ViewBuilder private func selectButton(_ folder: Folder?) -> some View {
        let name = folder == nil ? "None" : folder!.name
        let symbol = folder == nil ? "folder.badge.questionmark" : "folder"

        Button {
            onSelect(folder)
            dismiss()
        } label: {
            #if os(iOS)
                HStack {
                    Label(name, systemImage: symbol)
                    Spacer()
                }
                .contentShape(.rect)
            #elseif os(macOS)
                Label(name, systemImage: symbol)
            #endif
        }
        .disabled(!canSelect(folder))
        .buttonStyle(.plain)
        .macOSListRow()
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
        #if os(iOS)
            LabeledContent(titleKey, value: selection?.name ?? "")
                .toNavigationLink {
                    FolderSelectView(canSelect: canSelect) {
                        selection = $0
                    }
                }
        #elseif os(macOS)
            let name = selection == nil ? "None" : selection!.name
            let symbol = selection == nil ? "folder.badge.questionmark" : "folder"

            LabeledContent(titleKey) {
                Label(name, systemImage: symbol)
                    .toNavigationLink {
                        FolderSelectView(canSelect: canSelect) {
                            selection = $0
                        }
                    }
            }
        #endif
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
