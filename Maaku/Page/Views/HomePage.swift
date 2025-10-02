import SwiftUI

struct HomePage: View {
    @RequiredEnvironment(\.navigationStatus) private var navigationStatus

    @Environment(\.windowHorizontalSizeClass) private var windowHorizontalSizeClass

    var body: some View {
        List(selection: Bindable(navigationStatus).target) {
            DefaultSection()
            FolderSection()
        }
        .listStyle(.sidebar)
        .headerProminence(.increased)
        .navigationTitle("Maaku")
        .toolbar { topBar }
        .toolbar { bottomBar }
    }

    private var topBar: some ToolbarContent {
        ToolbarItemGroup(placement: .topBarTrailing) {
            SettingsModal.Button()
        }
    }

    private var bottomBar: some ToolbarContent {
        ToolbarItemGroup(placement: .bottomBar) {
            FolderAdd.Button()
            Spacer()
            if windowHorizontalSizeClass != .regular {
                BookmarkAdd.Button()
            }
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
