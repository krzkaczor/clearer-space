import Foundation
import FamilyControls

final class SharedDefaults {
    static let shared = SharedDefaults()

    private let defaults: UserDefaults

    init() {
        defaults = UserDefaults(suiteName: AppConstants.appGroupID) ?? .standard
    }

    var selectedApps: FamilyActivitySelection? {
        get {
            guard let data = defaults.data(forKey: AppConstants.DefaultsKey.selectedApps) else { return nil }
            return try? JSONDecoder().decode(FamilyActivitySelection.self, from: data)
        }
        set {
            guard let newValue else {
                defaults.removeObject(forKey: AppConstants.DefaultsKey.selectedApps)
                return
            }
            let data = try? JSONEncoder().encode(newValue)
            defaults.set(data, forKey: AppConstants.DefaultsKey.selectedApps)
        }
    }

    var unlockExpiryDate: Date? {
        get { defaults.object(forKey: AppConstants.DefaultsKey.unlockExpiryDate) as? Date }
        set { defaults.set(newValue, forKey: AppConstants.DefaultsKey.unlockExpiryDate) }
    }

    var hasCompletedOnboarding: Bool {
        get { defaults.bool(forKey: AppConstants.DefaultsKey.hasCompletedOnboarding) }
        set { defaults.set(newValue, forKey: AppConstants.DefaultsKey.hasCompletedOnboarding) }
    }

    var showBreathingExercise: Bool {
        get { defaults.bool(forKey: AppConstants.DefaultsKey.showBreathingExercise) }
        set { defaults.set(newValue, forKey: AppConstants.DefaultsKey.showBreathingExercise) }
    }
}
