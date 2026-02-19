import SwiftUI
import FamilyControls

@Observable
final class AuthorizationService {
    var isAuthorized: Bool = AuthorizationCenter.shared.authorizationStatus == .approved

    func requestAuthorization() async throws {
        try await AuthorizationCenter.shared.requestAuthorization(for: .individual)
        await MainActor.run {
            isAuthorized = AuthorizationCenter.shared.authorizationStatus == .approved
        }
    }

    func checkStatus() {
        isAuthorized = AuthorizationCenter.shared.authorizationStatus == .approved
    }
}
