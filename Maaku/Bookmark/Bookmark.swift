import Foundation
import SwiftData

@Model final class Bookmark {
    var link: URL?

    var name = ""

    var note = ""

    var order = Order.min

    var createdAt = Date.now

    var updatedAt = Date.now

    var deletedAt: Date?

    var refreshedAt: Date?

    var metadataUrl: URL?

    var metadataTitle = ""

    var metadataSummary = ""

    var metadataSite = ""

    @Attribute(.externalStorage)
    var metadataIcon: Data?

    @Attribute(.externalStorage)
    var metadataImage: Data?

    @Relationship
    var folder: Folder?

    init(
        link: URL? = nil,
        name: String = "",
        note: String = "",
        order: Int = Order.min,
        createdAt: Foundation.Date = .now,
        updatedAt: Foundation.Date = .now,
        deletedAt: Date? = nil,
        refreshedAt: Date? = nil,
        metadataUrl: URL? = nil,
        metadataTitle: String = "",
        metadataSummary: String = "",
        metadataSite: String = "",
        metadataIcon: Data? = nil,
        metadataImage: Data? = nil,
        folder: Folder? = nil
    ) {
        self.link = link
        self.name = name
        self.note = note
        self.order = order
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.deletedAt = deletedAt
        self.refreshedAt = refreshedAt
        self.metadataUrl = metadataUrl
        self.metadataTitle = metadataTitle
        self.metadataSummary = metadataSummary
        self.metadataSite = metadataSite
        self.metadataIcon = metadataIcon
        self.metadataImage = metadataImage
        self.folder = folder
    }

    var url: URL {
        metadataUrl ?? link ?? URL(string: "@_@")!
    }

    var host: String {
        url.host() ?? ""
    }

    var site: String {
        metadataSite
    }

    var subject: String {
        switch true {
        case !name.isEmpty: name
        case !metadataTitle.isEmpty: metadataTitle
        case !metadataSite.isEmpty: metadataSite
        default: url.absoluteString
        }
    }

    var body: String {
        switch true {
        case !note.isEmpty: note
        default: metadataSummary
        }
    }

    var pic: Data? {
        metadataImage ?? metadataIcon
    }

    var isSoftDeleted: Bool {
        deletedAt != nil
    }

    func refresh() async throws {
        let metadata = try await LinkMetadata.fetched(from: url)

        self.metadataUrl = metadata.url
        self.metadataSite = metadata.site ?? ""
        self.metadataTitle = metadata.title ?? ""
        self.metadataSummary = metadata.summary ?? ""
        self.metadataIcon = metadata.icon
        self.metadataImage = metadata.image
        self.refreshedAt = .now
    }

    func softDelete() {
        folder?.remove(self)
        deletedAt = .now
    }

    func hardDelete() {
        folder?.remove(self)
        deleteInContext()
    }
}
