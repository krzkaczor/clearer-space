import DeviceActivity
import Foundation

final class ScheduleManager {
    private let center = DeviceActivityCenter()

    func scheduleReShield(afterMinutes minutes: Int) {
        let now = Date()
        let end = Calendar.current.date(byAdding: .minute, value: minutes, to: now)!

        let startComponents = Calendar.current.dateComponents([.hour, .minute, .second], from: now)
        let endComponents = Calendar.current.dateComponents([.hour, .minute, .second], from: end)

        let schedule = DeviceActivitySchedule(
            intervalStart: startComponents,
            intervalEnd: endComponents,
            repeats: false
        )

        do {
            try center.startMonitoring(AppConstants.activityName, during: schedule)
        } catch {
            print("Failed to schedule re-shield: \(error)")
        }
    }

    func stopMonitoring() {
        center.stopMonitoring([AppConstants.activityName])
    }
}
