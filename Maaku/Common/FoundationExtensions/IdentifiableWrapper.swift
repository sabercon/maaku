import Foundation

nonisolated struct IdentifiableWrapper<Wrapped: Hashable>: Identifiable {
    let id: Wrapped

    init(_ wrapped: Wrapped) {
        self.id = wrapped
    }
}
