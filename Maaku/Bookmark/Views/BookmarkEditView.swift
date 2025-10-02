import SwiftData
import SwiftUI

struct BookmarkEditView: View {
    private let bookmark: Bookmark?

    @State private var newLink: String
    @State private var newName: String
    @State private var newNote: String
    @State private var newFolder: Optional<Folder>

    @Environment(\.modelContext) private var modelContext

    init(_ bookmark: Bookmark? = nil, defaultFolder: Folder? = nil) {
        self.bookmark = bookmark
        self.newLink = bookmark?.link?.absoluteString ?? Pasteboard.string?.detectedWebLink ?? ""
        self.newName = bookmark?.name ?? ""
        self.newNote = bookmark?.note ?? ""
        self.newFolder = bookmark?.folder ?? defaultFolder
    }

    var body: some View {
        Form {
            Section {
                TextField("Link", text: $newLink)
                    .defaultFocused()
                    .textContentType(.URL)
                    .keyboardType(.URL)
            }

            Section {
                TextField("Name", text: $newName)
                TextField("Note", text: $newNote, axis: .vertical)
                    .lineLimit(4...)
            }

            FolderSelector("Folder", selection: $newFolder)
        }
        .listSectionSpacing(.compact)
        .navigationInlineTitle(bookmark == nil ? "New Bookmark" : "Edit Bookmark")
        .toolbar {
            ToolbarConfirmButton(disabled: !isURLValid) {
                upsert()
            }
        }
    }

    private var isURLValid: Bool {
        URL(string: newLink) != nil
    }

    private func upsert() {
        guard let newLink = URL(string: newLink) else { return }

        if let bookmark {
            bookmark.update(
                link: .to(newLink), name: .to(newName), note: .to(newNote), folder: .to(newFolder)
            )
        } else {
            let newBookmark = Bookmark.create(
                link: newLink, name: newName, note: newNote, folder: newFolder
            )
            modelContext.insert(newBookmark)
        }
    }
}

#Preview("Add", traits: .sampleData) {
    NavigationStack {
        BookmarkEditView()
    }
}

#Preview("Edit", traits: .sampleData) {
    NavigationStack {
        BookmarkEditView(Bookmark.example)
    }
}
