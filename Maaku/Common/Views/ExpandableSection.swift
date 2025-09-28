import SwiftUI

struct ExpandableSection<Content: View>: View {
    private let titleKey: LocalizedStringKey
    private let content: Content

    @ExpansionStatus private var expansionStatus: Bool

    init(
        _ titleKey: LocalizedStringKey,
        storageKey: String,
        isExpandedByDefault: Bool = true,
        isExpansionStatusReadOnly: Bool = false,
        @ViewBuilder content: () -> Content,
    ) {
        self.titleKey = titleKey
        self.content = content()
        self._expansionStatus = ExpansionStatus(
            wrappedValue: isExpandedByDefault,
            storageKey,
            readOnly: isExpansionStatusReadOnly,
        )
    }

    var body: some View {
        Section(titleKey, isExpanded: $expansionStatus) {
            content
        }
    }
}

#Preview {
    List {
        ExpandableSection(
            "Header1",
            storageKey: "test1",
            isExpandedByDefault: true,
            isExpansionStatusReadOnly: true,
        ) {
            Text("Content")
        }

        ExpandableSection(
            "Header2",
            storageKey: "test2",
            isExpandedByDefault: false,
            isExpansionStatusReadOnly: false,
        ) {
            Text("Content")
        }
    }
    .listStyle(.sidebar)
}
