nonisolated extension RangeReplaceableCollection where Element: Equatable {
    @discardableResult
    mutating func removeOne(_ element: Element) -> Bool {
        guard let i = firstIndex(of: element) else {
            return false
        }

        remove(at: i)
        return true
    }
}
