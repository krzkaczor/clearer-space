import SwiftUI
import FamilyControls

@Observable
final class AppBlockingModel {
    var activitySelection = FamilyActivitySelection()
    var isShielded = false
    var showBreathingFlow = false

    private let shieldManager = ShieldManager()
    private let scheduleManager = ScheduleManager()

    init() {
        loadSelection()
        reapplyShieldsIfNeeded()
    }

    func loadSelection() {
        if let saved = SharedDefaults.shared.selectedApps {
            activitySelection = saved
            isShielded = !saved.applicationTokens.isEmpty || !saved.categoryTokens.isEmpty
        }
    }

    func saveAndApplyShields() {
        SharedDefaults.shared.selectedApps = activitySelection
        let hasApps = !activitySelection.applicationTokens.isEmpty || !activitySelection.categoryTokens.isEmpty

        if hasApps {
            shieldManager.applyShields(selection: activitySelection)
            isShielded = true
        } else {
            shieldManager.removeShields()
            isShielded = false
        }
    }

    func unlockApps(forMinutes minutes: Int) {
        shieldManager.removeShields()
        isShielded = false

        let expiryDate = Date().addingTimeInterval(TimeInterval(minutes * 60))
        SharedDefaults.shared.unlockExpiryDate = expiryDate

        scheduleManager.scheduleReShield(afterMinutes: minutes)
    }

    func reapplyShieldsIfNeeded() {
        if let expiry = SharedDefaults.shared.unlockExpiryDate, Date() >= expiry {
            SharedDefaults.shared.unlockExpiryDate = nil
            saveAndApplyShields()
        }
    }
}
