import Foundation

nonisolated enum UpdateItem<T> {
    case to(newValue: T)
    case ignored

    func apply(f: (T) -> Void) {
        switch self {
        case .to(let newValue): f(newValue)
        case .ignored: break
        }
    }
}
