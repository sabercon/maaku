import SwiftUI

struct HomePage: View {
    @RequiredEnvironment(\.navigationStatus) private var navigationStatus

    @Environment(\.windowHorizontalSizeClass) private var windowHorizontalSizeClass

    var body: some View {
        List(selection: Bindable(navigationStatus).target) {
            defaultSection
            FolderSection()
        }
        .listStyle(.sidebar)
        .headerProminence(.increased)
        .navigationTitle("Maaku")
        .toolbar {
            #if os(iOS)
                let canAddBookmark = windowHorizontalSizeClass != .regular
            #elseif os(macOS)
                let canAddBookmark = false
            #endif
            PageToolbar.addActions(canAddBookmark: canAddBookmark)

            #if os(iOS)
                PageToolbar.settings
            #endif
        }
    }

    private var defaultSection: some View {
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

#Preview(traits: .controls, .sampleData) {
    NavigationStack {
        HomePage()
            .environment(\.navigationStatus, .init())
            .environment(\.windowHorizontalSizeClass, .compact)
    }
}

#Preview("Sidebar", traits: .controls, .sampleData) {
    NavigationStack {
        HomePage()
            .environment(\.navigationStatus, .init())
            .environment(\.windowHorizontalSizeClass, .regular)
    }
}
