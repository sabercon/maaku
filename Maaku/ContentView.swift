import SwiftUI

struct ContentView: View {
    private let navigationStatus = NavigationStatus<NavigationTarget>()

    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    var body: some View {
        NavigationSplitView {
            HomePage()
                #if os(macOS)
                    .navigationSplitViewColumnWidth(min: 250, ideal: 250)
                #endif
        } detail: {
            NavigationStack {
                if let target = navigationStatus.target {
                    target.destination()
                        .navigationDestination(for: NavigationTarget.self) {
                            $0.destination()
                        }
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
}

#Preview(traits: .sampleData) {
    ContentView()
}
