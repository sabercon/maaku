import SwiftUI

struct DefaultSection: View {
    var body: some View {
        ExpandableSection("Default", storageKey: "ROOT:DEFAULT") {
            Label("All", systemImage: "bookmark")
                .toNavigationLink(value: NavigationTarget.all)
            
            Label("Unsorted", systemImage: "tray")
                .toNavigationLink(value: NavigationTarget.unsorted)

            Label("Recently Deleted", systemImage: "trash")
                .toNavigationLink(value: NavigationTarget.deleted)
        }
    }
}

#Preview {
    List {
        DefaultSection()
    }
    .listStyle(.sidebar)
}
