import Foundation

@Observable class NavigationStatus<Target: Hashable> {
    var target: Target?

    @discardableResult
    func resetTarget(from: Target, to: Target) -> Bool {
        guard target == from else { return false }

        target = to
        return true
    }
}
