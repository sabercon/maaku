import SwiftData
import SwiftUI

struct PreviewSampleData: PreviewModifier {
    static func makeSharedContext() throws -> ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Bookmark.self, configurations: config)
        let context = container.mainContext

        seedData(in: context)

        return container
    }

    func body(content: Content, context: ModelContainer) -> some View {
        content.modelContainer(context)
    }

    private static func seedData(in context: ModelContext) {
        let folders = Folder.examplesTree()
        folders.forEach { context.insert($0) }

        let bookmarks = Bookmark.examples()
        bookmarks.prefix(4).forEach { folders[0].append($0) }
        bookmarks.suffix(4).forEach { $0.softDelete() }
        bookmarks.forEach { context.insert($0) }
    }
}

extension PreviewTrait where T == Preview.ViewTraits {
    static let sampleData = modifier(PreviewSampleData())
}

extension Folder {
    static func examplesTree() -> [Folder] {
        let roots = (1...4).map { Folder(name: "Root\($0)", order: $0) }

        (1...3).reversed().forEach {
            roots[0].append(Folder(name: "Root1 Sub\($0)"))
        }
        (1...2).reversed().forEach {
            roots[0].children![0].append(Folder(name: "Root1 Sub1 Sub\($0)"))
        }

        (1...5).reversed().forEach {
            roots[2].append(Folder(name: "Root3 Sub\($0)"))
        }

        return roots
    }

    static func exampleRoot() -> Folder {
        examplesTree()[0]
    }

    static func exampleLeaf() -> Folder {
        examplesTree()[1]
    }

    static func exampleRootWithBookmarks() -> Folder {
        let folder = exampleRoot()
        Bookmark.examples().forEach { folder.append($0) }
        return folder
    }

    static func exampleLeafWithBookmarks() -> Folder {
        let folder = exampleLeaf()
        Bookmark.examples().forEach { folder.append($0) }
        return folder
    }
}

extension Bookmark {
    static func examples() -> [Bookmark] {
        let bookmarks = [
            "https://www.youtube.com/@wenkaiyn",
            "https://x.com/wenkaiyn",
            "https://www.reddit.com/user/wenkaiyn/",
            "https://github.com/sabercon/mini-calendar",
            "https://developer.apple.com/design/human-interface-guidelines",
            "https://support.apple.com/guide/applestyleguide/welcome/web",
            "https://www.bilibili.com/video/BV1Ee4y1Z7NZ?share_source=copy_web",
            "https://mp.weixin.qq.com/s/EO4AbNdgr3dfiyU7lIxRhg",
            "https://www.zhihu.com/question/1904638825868785238",
            "https://www.swift.org/documentation/",
            "https://www.hackingwithswift.com/100/swiftui",
            "https://www.swiftful-thinking.com/store",
        ].map { Bookmark(link: URL(string: $0)!) }

        return bookmarks
    }

    @MainActor
    static func examplesRefreshed() -> [Bookmark] {
        let bookmarks = examples()
        bookmarks.forEach { $0.startRefreshing() }
        return bookmarks
    }

    static func examplesDeleted() -> [Bookmark] {
        let bookmarks = examples()
        bookmarks.forEach { $0.softDelete() }
        return bookmarks
    }

    static func example() -> Bookmark {
        examples()[0]
    }

    @MainActor
    static func exampleRefreshed() -> Bookmark {
        let bookmark = example()
        bookmark.startRefreshing()
        return bookmark
    }

    static func exampleDeleted() -> Bookmark {
        examplesDeleted()[0]
    }
}
