import Foundation
import os

extension Folder {
    @discardableResult
    static func insert(name: String, parent: Folder?) -> Self {
        let newModel = Self(name: name)
        parent.append(newModel)
        return newModel
    }

    func update(
        name: UpdateItem<String> = .ignored,
        parent: UpdateItem<Folder?> = .ignored,
    ) {
        name.apply { self.name = $0 }
        parent.apply { $0.append(self) }
        self.updatedAt = Date.now
    }

    func canAppend(_ child: Folder) -> Bool {
        !isDescendant(of: child)
    }

    func append(_ child: Folder) {
        (self as Folder?).append(child)
    }

    func append(_ bookmark: Bookmark) {
        (self as Folder?).append(bookmark)
    }
}

nonisolated extension Folder? {
    func append(_ child: Folder) {
        if self == child.parent {
            return
        }

        guard self == nil || self!.canAppend(child) else {
            Log.data.fault("Cannot append folder '\(child.name)' in '\(self!.name)'")
            return
        }

        child.parent?.remove(child)
        self?.children.append(child)

        child.parent = self
        child.order = Order.min
    }

    func append(_ bookmark: Bookmark) {
        if self == bookmark.folder {
            return
        }

        bookmark.folder?.remove(bookmark)
        self?.bookmarks.append(bookmark)

        bookmark.folder = self
        bookmark.order = Order.min
    }
}
