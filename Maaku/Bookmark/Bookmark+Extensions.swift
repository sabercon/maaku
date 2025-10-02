import Foundation
import os

extension Bookmark {
    @MainActor
    @discardableResult
    static func create(link: URL, name: String, note: String, folder: Folder?) -> Self {
        let newModel = Self(link: link, name: name, note: note)
        newModel.startRefreshing()
        folder.append(newModel)
        return newModel
    }

    @MainActor
    func update(
        link: UpdateItem<URL> = .ignored,
        name: UpdateItem<String> = .ignored,
        note: UpdateItem<String> = .ignored,
        folder: UpdateItem<Folder?> = .ignored,
    ) {
        link.apply { updateLink($0) }
        name.apply { self.name = $0 }
        note.apply { self.note = $0 }
        folder.apply { $0.append(self) }
        self.updatedAt = Date.now
    }

    @MainActor
    func startRefreshing() {
        Task {
            do {
                try await refresh()
            } catch {
                Log.network.notice("Could not get metadata from \(self.url): \(error)")
            }
        }
    }

    @MainActor
    private func updateLink(_ link: URL) {
        guard self.link != link else { return }

        self.link = link
        startRefreshing()
    }
}
