import SwiftData
import os

nonisolated extension PersistentModel {
    func deleteInContext() {
        guard let modelContext else {
            Log.data.fault("Failed to delete: modelContext is nil")
            return
        }

        modelContext.delete(self)
    }

    func saveInContext() {
        guard let modelContext else {
            Log.data.fault("Failed to save: modelContext is nil")
            return
        }

        do {
            try modelContext.save()
        } catch {
            Log.data.fault("Failed to save in modelContext: \(error)")
        }
    }
}
