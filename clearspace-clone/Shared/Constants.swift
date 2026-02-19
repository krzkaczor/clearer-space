import Foundation
import DeviceActivity
import ManagedSettings

enum AppConstants {
    static let appGroupID = "group.kk.clearspace-clone"
    static let activityName = DeviceActivityName("clearspace.unlock.timer")
    static let eventName = DeviceActivityEvent.Name("clearspace.unlock.expired")
    static let managedSettingsStoreName = ManagedSettingsStore.Name("clearspace.shielded.apps")

    enum DefaultsKey {
        static let selectedApps = "selectedApps"
        static let unlockExpiryDate = "unlockExpiryDate"
        static let hasCompletedOnboarding = "hasCompletedOnboarding"
        static let showBreathingExercise = "showBreathingExercise"
    }
}
