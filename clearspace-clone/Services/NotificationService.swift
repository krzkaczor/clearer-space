import UserNotifications

final class NotificationService {
    static let shared = NotificationService()
    static let breathingCategoryID = "BREATHING_EXERCISE"
    static let breathingActionID = "START_BREATHING"

    func requestPermission() async {
        do {
            try await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge])
        } catch {
            print("Notification permission denied: \(error)")
        }
    }

    func registerCategories() {
        let startAction = UNNotificationAction(
            identifier: Self.breathingActionID,
            title: "Start Breathing",
            options: [.foreground]
        )

        let category = UNNotificationCategory(
            identifier: Self.breathingCategoryID,
            actions: [startAction],
            intentIdentifiers: []
        )

        UNUserNotificationCenter.current().setNotificationCategories([category])
    }

    func fireBreathingNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Time to Breathe"
        content.body = "Complete a breathing exercise to unlock the app."
        content.sound = .default
        content.categoryIdentifier = Self.breathingCategoryID

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 0.1, repeats: false)
        let request = UNNotificationRequest(identifier: "breathing-\(UUID().uuidString)", content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request)
    }
}
