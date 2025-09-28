import SwiftUI

@propertyWrapper struct RequiredEnvironment<Value>: DynamicProperty {
    @Environment private var env: Value?

    init(_ keyPath: KeyPath<EnvironmentValues, Value?>) {
        _env = Environment(keyPath)
    }

    var wrappedValue: Value {
        if let env {
            return env
        } else {
            fatalError("Environment value \(Value.self) is required but not provided")
        }
    }
}
