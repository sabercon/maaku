import SwiftUI
import os

extension Binding<Bool> {
    init<V>(from binding: Binding<V?>) {
        self.init(
            get: {
                binding.wrappedValue != nil
            },
            set: {
                if $0 {
                    Log.general.fault("Cannot set `true` for Bool Binding using wrapping")
                } else {
                    binding.wrappedValue = nil
                }
            }
        )
    }
}

extension Binding {
    func toBool<Wrapped>() -> Binding<Bool> where Value == Wrapped? {
        Binding<Bool>(from: self)
    }
}
