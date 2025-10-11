import SwiftUI

struct BookmarkDetailView: View {
    private let bookmark: Bookmark

    init(_ bookmark: Bookmark) {
        self.bookmark = bookmark
    }

    var body: some View {
        List {
            Section("Basic") {
                textBlock("Link", text: bookmark.link?.absoluteString ?? "")
                textBlock("Name", text: bookmark.name)
                textBlock("Note", text: bookmark.note)
            }

            Section("Metadata") {
                textBlock("Canonical Link", text: bookmark.metadataUrl?.absoluteString ?? "")
                textBlock("Site", text: bookmark.metadataSite)
                textBlock("Title", text: bookmark.metadataTitle)
                textBlock("Summary", text: bookmark.metadataSummary)
            }

            Section("Time") {
                datetimeBlock("Created At", date: bookmark.createdAt)
                datetimeBlock("Updated At", date: bookmark.updatedAt)
                if let refreshedAt = bookmark.refreshedAt {
                    datetimeBlock("Refreshed At", date: refreshedAt)
                }
            }
        }
        .macOSList()
        .navigationInlineTitle("Bookmark Detail")
    }

    private func textBlock(_ name: LocalizedStringKey, text: String) -> some View {
        VStack(alignment: .leading) {
            title(name)
            if text.isEmpty {
                Text("(Empty)")
                    .font(.callout)
                    .foregroundStyle(.secondary)
            } else {
                Text(text)
                    .textSelection(.enabled)
            }
        }
        .macOSListRow()
    }

    private func datetimeBlock(_ name: LocalizedStringKey, date: Date) -> some View {
        LabeledContent(name, value: date.formatted(date: .numeric, time: .shortened))
            .macOSListRow()
    }

    private func title(_ name: LocalizedStringKey) -> some View {
        Text(name)
            .font(.headline)
            .bold()
    }
}

#Preview {
    NavigationStack {
        BookmarkDetailView(.example())
    }
}

#Preview("Refreshed") {
    NavigationStack {
        BookmarkDetailView(.exampleRefreshed())
    }
}
