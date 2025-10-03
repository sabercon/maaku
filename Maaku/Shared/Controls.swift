import SwiftUI

struct BasicControls: ViewModifier {
    func body(content: Content) -> some View {
        content
            .setupModalControl(BookmarkAdd())
            .setupModalControl(BookmarkEdit())
            .setupModalControl(BookmarkMove())
            .setupModalControl(BookmarkDetail())
            .setupModalControl(FolderAdd())
            .setupModalControl(FolderQuickAdd())
            .setupModalControl(FolderRename())
            .setupModalControl(FolderMove())
            .setupModalControl(FolderDelete())
            .setupModalControl(SettingsModal())
            .setupModalControl(SafariModal())
    }
}

struct PreviewControls: PreviewModifier {
    static func makeSharedContext() throws -> BasicControls {
        BasicControls()
    }

    func body(content: Content, context: BasicControls) -> some View {
        content.modifier(context)
    }
}

extension PreviewTrait where T == Preview.ViewTraits {
    static let controls = modifier(PreviewControls())
}
