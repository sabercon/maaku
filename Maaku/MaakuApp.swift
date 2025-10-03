import SwiftData
import SwiftUI

@main
struct MaakuApp: App {
    init() {
        AppInit.common()
    }

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([Bookmark.self, Folder.self])
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            let container = try ModelContainer(for: schema, configurations: [config])
            return container
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
