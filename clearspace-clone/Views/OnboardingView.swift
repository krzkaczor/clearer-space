import SwiftUI

struct OnboardingView: View {
    let authService: AuthorizationService
    @State private var isRequesting = false
    @State private var errorMessage: String?

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            Image(systemName: "lungs.fill")
                .font(.system(size: 80))
                .foregroundStyle(.blue)

            Text("Clear Space")
                .font(.largeTitle.bold())

            Text("Take a breath before using distracting apps. We need Screen Time access to help you stay mindful.")
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)

            Spacer()

            if let errorMessage {
                Text(errorMessage)
                    .font(.caption)
                    .foregroundStyle(.red)
                    .padding(.horizontal)
            }

            Button {
                authorize()
            } label: {
                if isRequesting {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                } else {
                    Text("Enable Screen Time Access")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                }
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding(.horizontal, 32)
            .disabled(isRequesting)

            Spacer()
                .frame(height: 40)
        }
    }

    private func authorize() {
        isRequesting = true
        errorMessage = nil

        Task {
            do {
                try await authService.requestAuthorization()
                SharedDefaults.shared.hasCompletedOnboarding = true
            } catch {
                errorMessage = "Authorization failed. Please try again."
            }
            isRequesting = false
        }
    }
}
