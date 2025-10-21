import SwiftData
import SwiftUI

enum PageToolbar {
    @ToolbarContentBuilder static func addActions(
        in folder: Folder? = nil,
        canAddFolder: Bool = true,
        canAddBookmark: Bool = true,
    ) -> some ToolbarContent {
        #if os(iOS)
            ToolbarItemGroup(placement: .bottomBar) {
                Group {
                    if canAddFolder {
                        FolderAdd.Button(defaultParent: folder)
                    }
                    Spacer()
                    if canAddBookmark {
                        BookmarkAdd.Button(defaultFolder: folder)
                    }
                }
                .hiddenOnEditing()
            }
        #elseif os(macOS)
            ToolbarItemGroup(placement: .primaryAction) {
                if canAddFolder {
                    FolderAdd.Button(defaultParent: folder)
                }
                if canAddBookmark {
                    BookmarkAdd.Button(defaultFolder: folder)
                }
            }
        #endif
    }

    #if os(iOS)
        @ToolbarContentBuilder static var settings: some ToolbarContent {
            ToolbarItem(placement: .primaryAction) {
                SettingsModal.Button()
            }
        }

        @ToolbarContentBuilder static var edit: some ToolbarContent {
            ToolbarItem(placement: .primaryAction) {
                EditButton()
            }
        }

        @ToolbarContentBuilder static func folderActions(_ folder: Folder) -> some ToolbarContent {
            ToolbarItemGroup(placement: .secondaryAction) {
                Group {
                    FolderRename.Button(folder)
                    FolderMove.Button(folder)
                    FolderQuickAdd.Button(parent: folder)
                }
                .hiddenOnEditing()
            }
        }

        struct MultiBookmarkActions: ToolbarContent {
            private let bookmarks: [Bookmark]
            private let isEditingAll: Bool
            private let requiresConfirm: Bool

            init(
                _ bookmarks: [Bookmark],
                selected: Set<PersistentIdentifier>,
                requiresConfirm: Bool = false
            ) {
                self.isEditingAll = selected.isEmpty
                self.bookmarks = isEditingAll ? bookmarks : bookmarks.filter(ids: selected)
                self.requiresConfirm = requiresConfirm
            }

            var body: some ToolbarContent {
                ToolbarItemGroup(placement: .bottomBar) {
                    Group {
                        BookmarkMove.Button(bookmarks, isEditingAll: isEditingAll)
                        Spacer()
                        BookmarkDelete.Button(
                            bookmarks,
                            isEditingAll: isEditingAll,
                            requiresConfirm: requiresConfirm,
                        )
                    }
                    .labelStyle(.titleOnly)
                    .disabled(bookmarks.isEmpty)
                    .visibleOnEditing()
                }
            }
        }
    #endif
}

#Preview(traits: .controls, .sampleData) {
    NavigationStack {
        Text("PREVIEW")
            .toolbar {
                PageToolbar.addActions()
                #if os(iOS)
                    PageToolbar.settings
                    PageToolbar.edit
                    PageToolbar.folderActions(Folder.exampleRoot())
                    PageToolbar.MultiBookmarkActions([], selected: [], requiresConfirm: true)
                #endif
            }
    }
}
