import Foundation
import SwiftData
import os

@Model final class Folder {
    var key = UUID().uuidString

    var name = ""

    var order = Order.min

    var createdAt = Date.now

    var updatedAt = Date.now

    @Relationship
    var parent: Folder?

    @Relationship(deleteRule: .cascade, inverse: \Folder.parent)
    var children: [Folder]?

    @Relationship(deleteRule: .nullify, inverse: \Bookmark.folder)
    var bookmarks: [Bookmark]?

    init(
        key: String = UUID().uuidString,
        name: String = "",
        order: Int = Order.min,
        createdAt: Foundation.Date = Date.now,
        updatedAt: Foundation.Date = Date.now,
        parent: Folder? = nil,
        children: [Folder]? = nil,
        bookmarks: [Bookmark]? = nil
    ) {
        self.key = key
        self.name = name
        self.order = order
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.parent = parent
        self.children = children
        self.bookmarks = bookmarks
    }

    var isLeaf: Bool {
        children.isEmpty
    }

    var isEmpty: Bool {
        bookmarks.isEmpty
    }

    var descendentCount: Int {
        children?.map { $0.descendentCount }.reduce(children.count, +) ?? 0
    }

    var bookmarkCount: Int {
        bookmarks.count
    }

    var sortedChildren: [Folder] {
        children?.sorted(using: KeyPathComparator(\.order)) ?? []
    }

    var sortedBookmarks: [Bookmark] {
        bookmarks?.sorted(using: KeyPathComparator(\.order)) ?? []
    }

    func isDescendant(of ancestor: Folder) -> Bool {
        if self == ancestor {
            return true
        }
        guard let parent else {
            return false
        }

        return parent.isDescendant(of: ancestor)
    }

    func remove(_ child: Folder) {
        children?.removeOne(child)
    }

    func remove(_ bookmark: Bookmark) {
        bookmarks?.removeOne(bookmark)
    }

    func canDeleteSafely() -> Bool {
        isEmpty && (children?.allSatisfy { $0.canDeleteSafely() } ?? true)
    }

    func hardDelete() {
        children?.forEach { $0.hardDelete() }
        bookmarks?.forEach { $0.softDelete() }
        ExpansionStatus.clean(key)

        parent?.remove(self)
        deleteInContext()
    }
}
