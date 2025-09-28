nonisolated extension Optional where Wrapped: Collection {
    var count: Int {
        self?.count ?? 0
    }

    var isEmpty: Bool {
        self?.isEmpty ?? true
    }
}

nonisolated extension Optional where Wrapped: Sequence, Wrapped.Element: Equatable {

    func contains(_ element: Wrapped.Element) -> Bool {
        self?.contains(element) ?? false
    }
}

nonisolated extension Optional {
    mutating func append<Element>(_ newElement: Element) where Wrapped == [Element] {
        if var self {
            self.append(newElement)
        } else {
            self = [newElement]
        }
    }
}
