import Foundation
import DeviceActivity
import ManagedSettings
import FamilyControls

class DeviceActivityMonitorExtension: DeviceActivityMonitor {
    private let store = ManagedSettingsStore(named: AppConstants.managedSettingsStoreName)

    override func intervalDidEnd(for activity: DeviceActivityName) {
        super.intervalDidEnd(for: activity)

        let defaults = UserDefaults(suiteName: AppConstants.appGroupID)
        defaults?.removeObject(forKey: AppConstants.DefaultsKey.unlockExpiryDate)

        guard let data = defaults?.data(forKey: AppConstants.DefaultsKey.selectedApps),
              let selection = try? JSONDecoder().decode(FamilyActivitySelection.self, from: data) else {
            return
        }

        let applications = selection.applicationTokens
        let categories = selection.categoryTokens

        store.shield.applications = applications.isEmpty ? nil : applications
        store.shield.applicationCategories = categories.isEmpty ? nil : .specific(categories)
    }
}
