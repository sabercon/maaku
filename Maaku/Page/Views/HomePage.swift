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
        .toolbar { actions }
    }

    @ToolbarContentBuilder private var actions: some ToolbarContent {
        #if os(iOS)
            ToolbarItemGroup(placement: .primaryAction) {
                SettingsModal.Button()
            }

            ToolbarItemGroup(placement: .bottomBar) {
                FolderAdd.Button()
                Spacer()
                if windowHorizontalSizeClass != .regular {
                    BookmarkAdd.Button()
                }
            }
        #elseif os(macOS)
            ToolbarItemGroup(placement: .primaryAction) {
                FolderAdd.Button()
            }
        #endif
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
