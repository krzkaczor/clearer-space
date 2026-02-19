import SwiftUI
import FamilyControls

struct ContentView: View {
    @Bindable var authService: AuthorizationService
    @Bindable var model: AppBlockingModel

    var body: some View {
        Group {
            if !authService.isAuthorized {
                OnboardingView(authService: authService)
            } else if model.showBreathingFlow {
                breathingFlow
            } else {
                mainContent
            }
        }
        .animation(.default, value: authService.isAuthorized)
        .animation(.default, value: model.showBreathingFlow)
    }

    @ViewBuilder
    private var breathingFlow: some View {
        NavigationStack {
            BreathingFlowView(model: model)
        }
    }

    @ViewBuilder
    private var mainContent: some View {
        NavigationStack {
            VStack(spacing: 32) {
                Spacer()

                Image(systemName: "lungs.fill")
                    .font(.system(size: 64))
                    .foregroundStyle(.blue)

                Text("Clear Space")
                    .font(.largeTitle.bold())

                if let expiry = SharedDefaults.shared.unlockExpiryDate, expiry > Date() {
                    VStack(spacing: 8) {
                        Image(systemName: "lock.open.fill")
                            .font(.title)
                            .foregroundStyle(.orange)
                        Text("Apps unlocked")
                            .font(.headline)
                        Text("Re-shielding at \(expiry.formatted(date: .omitted, time: .shortened))")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }

                AppSelectionView(model: model)

                Spacer()
            }
            .padding()
            .navigationTitle("Clear Space")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct BreathingFlowView: View {
    @Bindable var model: AppBlockingModel
    @State private var breathingComplete = false

    var body: some View {
        if breathingComplete {
            UnlockDurationView { minutes in
                model.unlockApps(forMinutes: minutes)
                model.showBreathingFlow = false
            }
        } else {
            BreathingExerciseView {
                breathingComplete = true
            }
        }
    }
}
