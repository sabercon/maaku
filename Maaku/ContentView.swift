import SwiftUI

struct ContentView: View {
    private let navigationStatus = NavigationStatus<NavigationTarget>()

    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    var body: some View {
        NavigationSplitView {
            HomePage()
        } detail: {
            NavigationStack {
                if let target = navigationStatus.target {
                    target.destination()
                        .navigationDestination(for: NavigationTarget.self) {
                            $0.destination()
                        }
                } else {
                    errorView
                }
            }
        }
        .modifier(BasicControls())
        .environment(\.navigationStatus, navigationStatus)
        .environment(\.windowHorizontalSizeClass, horizontalSizeClass)
        .onChange(of: horizontalSizeClass, initial: true) {
            if horizontalSizeClass == .regular && navigationStatus.target == nil {
                navigationStatus.target = .all
            }
        }
    }

    @ViewBuilder var errorView: some View {
        let desc = Text("This page is not expected to be seen. 😨")

        ContentUnavailableView("BUG FOUND", systemImage: "ladybug", description: desc)
    }
}

#Preview(traits: .sampleData) {
    ContentView()
}
