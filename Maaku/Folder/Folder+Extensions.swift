import Foundation
import SwiftData
import os

extension Folder {
    @discardableResult
    static func create(name: String, parent: Folder?) -> Self {
        let newModel = Self(name: name)
        parent.append(newModel)
        return newModel
    }

    func update(
        name: UpdateItem<String> = .noAction,
        parent: UpdateItem<Folder?> = .noAction,
    ) {
        name.apply { self.name = $0 }
        parent.apply { $0.append(self) }
        self.updatedAt = .now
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

    func append(_ bookmarks: [Bookmark]) {
        (self as Folder?).append(bookmarks)
    }

    static func childrenPredicate(parent: Folder?) -> Predicate<Folder> {
        let parentID = parent?.persistentModelID

        return #Predicate { folder in folder.parent?.persistentModelID == parentID }
    }
}

nonisolated extension Folder? {
    func canAppend(_ child: Folder) -> Bool {
        self?.canAppend(child) ?? true
    }

    func append(_ child: Folder) {
        if self == child.parent {
            return
        }

        guard self.canAppend(child) else {
            Log.data.fault("Cannot append folder '\(child.name)' in '\(self!.name)'.")
            return
        }

        child.parent?.remove(child)
        self?.children.append(child)

        child.parent = self
        child.order = Order.min
    }

    func append(_ bookmark: Bookmark) {
        append([bookmark])
    }

    func append(_ bookmarks: [Bookmark]) {
        var nextOrder = Order.min

        for bookmark in bookmarks {
            if self == bookmark.folder {
                continue
            }

            bookmark.folder?.remove(bookmark)
            self?.bookmarks.append(bookmark)

            bookmark.folder = self
            bookmark.order = nextOrder

            nextOrder += 1
        }
    }
}
