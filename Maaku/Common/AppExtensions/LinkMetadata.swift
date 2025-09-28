import LinkPresentation
import Playgrounds
import UniformTypeIdentifiers

nonisolated struct LinkMetadata {
    let url: URL?
    let title: String?
    let summary: String?
    let site: String?
    let icon: Data?
    let image: Data?

    static func fetched(from url: URL) async throws -> LinkMetadata {
        let metadata = try await LPMetadataProvider().startFetchingMetadata(for: url)

        return LinkMetadata(
            url: metadata.url,
            title: metadata.title,
            summary: metadata.value(forKey: "_summary") as? String,
            site: metadata.value(forKey: "_siteName") as? String,
            icon: await metadata.iconProvider?.loadImage(),
            image: await metadata.imageProvider?.loadImage(),
        )
    }
}

nonisolated extension NSItemProvider {
    func loadImage() async -> Data? {
        let item = try? await loadItem(forTypeIdentifier: UTType.image.identifier)

        if let data = item as? Data {
            return data
        }
        if let url = item as? URL, let data = try? Data(contentsOf: url) {
            return data
        }

        return nil
    }
}

#Playground {
    let url = URL(string: "https://github.com/sabercon/mini-calendar")!
    let metadata = try await LPMetadataProvider().startFetchingMetadata(for: url)

    _ = metadata.url
    _ = metadata.title
    metadata.value(forKey: "_summary")
    metadata.value(forKey: "_siteName")
    metadata.value(forKey: "_originalTitle")
}
