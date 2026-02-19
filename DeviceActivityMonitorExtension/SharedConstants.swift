import Foundation
import ManagedSettings

enum AppConstants {
    static let appGroupID = "group.kk.clearspace-clone"
    static let managedSettingsStoreName = ManagedSettingsStore.Name("clearspace.shielded.apps")

    enum DefaultsKey {
        static let selectedApps = "selectedApps"
        static let unlockExpiryDate = "unlockExpiryDate"
    }
}
