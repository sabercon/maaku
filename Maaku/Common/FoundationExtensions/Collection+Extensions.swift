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

nonisolated extension RangeReplaceableCollection where Element: Identifiable {
    func filter(ids: Set<Element.ID>) -> Self {
        filter { ids.contains($0.id) }
    }
}

nonisolated extension Sequence where Element: Identifiable {
    func first(id: Element.ID) -> Element? {
        first { $0.id == id }
    }
}
