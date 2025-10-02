import SwiftUI

struct BasicControls: ViewModifier {
    private let bookmarkAdd = BookmarkAdd()
    private let bookmarkEdit = BookmarkEdit()
    private let bookmarkMove = BookmarkMove()
    private let bookmarkDetail = BookmarkDetail()

    private let folderAdd = FolderAdd()
    private let folderQuickAdd = FolderQuickAdd()
    private let folderRename = FolderRename()
    private let folderMove = FolderMove()
    private let folderDelete = FolderDelete()

    private let settingsModal = SettingsModal()
    private let safariViewModal = SafariModal()

    func body(content: Content) -> some View {
        content
            .setupModalControl(bookmarkAdd)
            .setupModalControl(bookmarkEdit)
            .setupModalControl(bookmarkMove)
            .setupModalControl(bookmarkDetail)
            .setupModalControl(folderAdd)
            .setupModalControl(folderQuickAdd)
            .setupModalControl(folderRename)
            .setupModalControl(folderMove)
            .setupModalControl(folderDelete)
            .setupModalControl(settingsModal)
            .setupModalControl(safariViewModal)
    }
}

struct PreviewControls: PreviewModifier {
    static func makeSharedContext() throws -> BasicControls {
        return BasicControls()
    }

    func body(content: Content, context: BasicControls) -> some View {
        content.modifier(context)
    }
}

extension PreviewTrait where T == Preview.ViewTraits {
    static let controls = modifier(PreviewControls())
}
