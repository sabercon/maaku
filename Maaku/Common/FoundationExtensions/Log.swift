import os

nonisolated enum Log {
    static let general = Logger(category: "general")

    static let data = Logger(category: "data")

    static let network = Logger(category: "network")

    static func greet() {
        Log.general.debug("Hello")
    }
}

nonisolated extension Logger {
    init(category: String) {
        self.init(subsystem: AppInfo.identifier, category: category)
    }
}
