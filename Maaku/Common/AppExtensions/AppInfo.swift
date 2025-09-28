import Foundation
import Playgrounds

nonisolated enum AppInfo {
    /// The app's bundle identifier (com.organization.MyApp)
    static var identifier: String {
        return Bundle.main.bundleIdentifier!
    }

    /// The app's name from the bundle (MyApp)
    static var name: String {
        return Bundle.main.infoDictionary?["CFBundleName"] as! String
    }

    /// The app's display name from the bundle (My App)
    static var displayName: String {
        return Bundle.main.infoDictionary?["CFBundleDisplayName"] as? String ?? name
    }

    /// The app's version number from the bundle (1.0.1)
    static var version: String {
        return Bundle.main.infoDictionary?["CFBundleShortVersionString"] as! String
    }

    /// The app's build number from the bundle (4)
    static var build: String {
        return Bundle.main.infoDictionary?["CFBundleVersion"] as! String
    }

    /// The icon files of the app, if available.
    public static var iconFiles: [String] {
        return Bundle.main.infoDictionary?["CFBundleIconFiles"] as? [String] ?? []
    }
}

#Playground {
    _ = Bundle.main.infoDictionary
    _ = AppInfo.identifier
    _ = AppInfo.name
    _ = AppInfo.displayName
    _ = AppInfo.version
    _ = AppInfo.build
    _ = AppInfo.iconFiles
}
