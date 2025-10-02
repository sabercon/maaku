import SwiftData
import SwiftUI

struct PreviewSampleData: PreviewModifier {
    static func makeSharedContext() throws -> ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Bookmark.self, configurations: config)
        let context = container.mainContext

        Folder.examples.reversed().forEach { context.insert($0) }
        Bookmark.examples.reversed().forEach { context.insert($0) }
        Bookmark.unsortedExamples.reversed().forEach { context.insert($0) }
        Bookmark.deletedExamples.reversed().forEach { context.insert($0) }

        return container
    }

    func body(content: Content, context: ModelContainer) -> some View {
        content.modelContainer(context)
    }
}

extension PreviewTrait where T == Preview.ViewTraits {
    static let sampleData = modifier(PreviewSampleData())
}

extension Folder {
    @MainActor
    static let examples = {
        let roots = (1...4).map { Folder(name: "Root\($0)") }

        (1...3).reversed().forEach {
            roots[0].append(Folder(name: "Root1 Sub\($0)"))
        }
        (1...2).reversed().forEach {
            roots[0].children![0].append(Folder(name: "Root1 Sub1 Sub\($0)"))
        }

        return roots
    }()

    @MainActor
    static var example: Folder {
        examples[0]
    }
}

extension Bookmark {
    @MainActor
    static let examples = {
        let bookmarks = [
            "https://www.youtube.com/@wenkaiyn",
            "https://www.youtube.com/watch?v=GgU-q_KTiKY&list=PLKinIr7xuSqhtrXFJoOoihEpkpOCGnRC4",
            "https://github.com/sabercon",
            "https://github.com/sabercon/mini-calendar",
            "https://x.com/wenkaiyn",
            "https://www.reddit.com/user/wenkaiyn/",
            "https://news.ycombinator.com/front",
            "https://developer.apple.com/develop/",
            "https://developer.apple.com/design/human-interface-guidelines",
            "https://support.apple.com/guide/applestyleguide/welcome/web",
        ].map { Bookmark(link: URL(string: $0)!) }
        bookmarks.reversed().forEach { Folder.example.append($0) }

        bookmarks.forEach { $0.startRefreshing() }

        return bookmarks
    }()

    @MainActor
    static let unsortedExamples = {
        let bookmarks = [
            "https://x.com/wenkaiyn/status/1880510433595163004",
            "https://www.reddit.com/r/macapps/comments/1i3yfc2/i_created_an_opensource_menu_bar_calendar/",
            "https://www.bilibili.com/video/BV1Ee4y1Z7NZ?share_source=copy_web",
            "https://mp.weixin.qq.com/s/EO4AbNdgr3dfiyU7lIxRhg",
            "https://www.zhihu.com/question/1904638825868785238",
        ].map { Bookmark(link: URL(string: $0)!) }

        return bookmarks
    }()

    @MainActor
    static let deletedExamples = {
        let bookmarks = [
            "https://juejin.cn/post/7460898880696320039",
            "https://v2ex.com/t/1130817#reply34",
            "https://www.swift.org/documentation/",
            "https://www.hackingwithswift.com/100/swiftui",
            "https://www.swiftful-thinking.com/store",
        ].map { Bookmark(link: URL(string: $0)!) }
        bookmarks.reversed().forEach { $0.softDelete() }

        return bookmarks
    }()

    @MainActor
    static var example: Bookmark {
        examples[0]
    }
}
