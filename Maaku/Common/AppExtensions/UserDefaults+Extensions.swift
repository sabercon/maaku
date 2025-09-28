import Foundation

nonisolated extension UserDefaults {
    static let keySeparator = ":"

    func optionalBool(forKey defaultName: String) -> Bool? {
        contains(defaultName) ? bool(forKey: defaultName) : nil
    }

    func contains(_ defaultName: String) -> Bool {
        self.object(forKey: defaultName) != nil
    }

    func keys() -> Dictionary<String, Any>.Keys {
        dictionaryRepresentation().keys
    }
}
