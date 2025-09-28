import SwiftUI

extension View {
    func toNavigationLink<D: View>(@ViewBuilder destination: () -> D) -> NavigationLink<Self, D> {
        NavigationLink(destination: destination) { self }
    }

    func toNavigationLink<P: Hashable>(value: P?) -> NavigationLink<Self, Never> {
        NavigationLink(value: value) { self }
    }

    func toNavigationLink<P: Codable & Hashable>(value: P?) -> NavigationLink<Self, Never> {
        NavigationLink(value: value) { self }
    }

    func navigationInlineTitle(_ title: Text) -> some View {
        navigationTitle(title)
            .toolbarTitleDisplayMode(.inline)
    }

    func navigationInlineTitle(_ titleKey: LocalizedStringKey) -> some View {
        navigationTitle(titleKey)
            .toolbarTitleDisplayMode(.inline)
    }

    func navigationInlineTitle<S: StringProtocol>(_ title: S) -> some View {
        navigationTitle(title)
            .toolbarTitleDisplayMode(.inline)
    }
}
