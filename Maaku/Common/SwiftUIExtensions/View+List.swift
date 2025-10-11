import SwiftUI

extension View {
    func listRowPlain() -> some View {
        listRowBackground(Color.clear)
            .listRowInsets(.init(top: 0, leading: 0, bottom: 0, trailing: 0))
    }

    func listSectionCompact() -> some View {
        self
            #if os(iOS)
                .listSectionSpacing(.compact)
            #endif
    }
}

#Preview {
    List {
        Text("ROW 1")
        Text("ROW 2")
            .listRowPlain()
        Text("ROW 3")

        Section {
            Text("SECTION 1")
        }
        Section {
            Text("SECTION 2")
        }
        .listSectionCompact()
    }
}
