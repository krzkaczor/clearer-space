import SwiftUI
import FamilyControls
import UserNotifications

@main
struct clearspace_cloneApp: App {
    @State private var authService = AuthorizationService()
    @State private var model = AppBlockingModel()
    @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            ContentView(authService: authService, model: model)
                .onOpenURL { _ in
                    checkBreathingFlag()
                }
                .onReceive(NotificationCenter.default.publisher(for: UIApplication.didBecomeActiveNotification)) { _ in
                    checkBreathingFlag()
                    model.reapplyShieldsIfNeeded()
                }
                .onChange(of: scenePhase) { _, newPhase in
                    if newPhase == .active {
                        checkBreathingFlag()
                        model.reapplyShieldsIfNeeded()
                    }
                }
        }
    }

    private func checkBreathingFlag() {
        if SharedDefaults.shared.showBreathingExercise {
            SharedDefaults.shared.showBreathingExercise = false
            model.showBreathingFlow = true
        }
    }
}

class AppDelegate: NSObject, UIApplicationDelegate, UNUserNotificationCenterDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        UNUserNotificationCenter.current().delegate = self
        NotificationService.shared.registerCategories()
        Task {
            await NotificationService.shared.requestPermission()
        }
        return true
    }

    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        if response.notification.request.content.categoryIdentifier == NotificationService.breathingCategoryID {
            SharedDefaults.shared.showBreathingExercise = true
        }
        completionHandler()
    }

    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        completionHandler([.banner, .sound])
    }
}
