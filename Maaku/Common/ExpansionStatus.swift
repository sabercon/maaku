import SwiftUI

@propertyWrapper struct ExpansionStatus: DynamicProperty {
    private let defaultValue: Bool
    private let readOnly: Bool

    @AppStorage private var isExpandedInStorage: Bool?
    @State private var isExpanded: Bool

    var wrappedValue: Bool {
        get { isExpanded }
        nonmutating set { update(newValue) }
    }

    var projectedValue: Binding<Bool> {
        Binding(
            get: { wrappedValue },
            set: { wrappedValue = $0 },
        )
    }

    init(wrappedValue: Bool = true, _ storageKey: String, readOnly: Bool = false) {
        self.defaultValue = wrappedValue
        self.readOnly = readOnly

        self._isExpandedInStorage = AppStorage(Self.keyPrefix + storageKey)
        self.isExpanded = _isExpandedInStorage.wrappedValue ?? wrappedValue
    }

    private func update(_ newValue: Bool) {
        isExpanded = newValue

        if readOnly { return }

        if isExpanded == defaultValue {
            // Can remove the stored value because it is the same as default
            isExpandedInStorage = nil
        } else {
            // Stores the updated value if it is not the same as default
            isExpandedInStorage = isExpanded
        }
    }
}

nonisolated extension ExpansionStatus {
    private static let keyPrefix = "SwiftNeko:ExpansionStatus:"

    static func clean(_ segment: String) {
        for k in UserDefaults.standard.keys() where k.hasPrefix(keyPrefix) && k.contains(segment) {
            UserDefaults.standard.removeObject(forKey: k)
        }
    }
}
