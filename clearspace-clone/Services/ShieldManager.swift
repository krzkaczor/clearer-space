import ManagedSettings
import FamilyControls

final class ShieldManager {
    private let store = ManagedSettingsStore(named: AppConstants.managedSettingsStoreName)

    func applyShields(selection: FamilyActivitySelection) {
        let applications = selection.applicationTokens
        let categories = selection.categoryTokens

        store.shield.applications = applications.isEmpty ? nil : applications
        store.shield.applicationCategories = categories.isEmpty ? nil : .specific(categories)
    }

    func removeShields() {
        store.shield.applications = nil
        store.shield.applicationCategories = nil
    }
}
