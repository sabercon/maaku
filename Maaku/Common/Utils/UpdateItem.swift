import Foundation

nonisolated enum UpdateItem<T> {
    case to(T)
    case noAction

    func apply(f: (T) -> Void) {
        switch self {
        case .to(let newValue): f(newValue)
        case .noAction: break
        }
    }
}
