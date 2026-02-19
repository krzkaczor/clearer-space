import SwiftUI

struct BreathingExerciseView: View {
    let onComplete: () -> Void

    @State private var phase: BreathPhase = .breatheIn
    @State private var circleScale: CGFloat = 0.4
    @State private var elapsedSeconds: Int = 0
    @State private var timer: Timer?

    private let totalDuration = 30
    private let breathDuration: Double = 4.0

    enum BreathPhase: String {
        case breatheIn = "Breathe In"
        case breatheOut = "Breathe Out"
    }

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            Text(phase.rawValue)
                .font(.title.bold())
                .animation(.easeInOut, value: phase)

            ZStack {
                Circle()
                    .fill(.blue.opacity(0.15))
                    .frame(width: 250, height: 250)

                Circle()
                    .fill(.blue.opacity(0.3))
                    .frame(width: 250 * circleScale, height: 250 * circleScale)

                Circle()
                    .fill(.blue)
                    .frame(width: 80 * circleScale, height: 80 * circleScale)
            }
            .frame(width: 250, height: 250)

            Text("\(totalDuration - elapsedSeconds)s remaining")
                .font(.headline)
                .foregroundStyle(.secondary)
                .monospacedDigit()

            Spacer()

            ProgressView(value: Double(elapsedSeconds), total: Double(totalDuration))
                .padding(.horizontal, 48)
        }
        .onAppear {
            startBreathing()
        }
        .onDisappear {
            timer?.invalidate()
        }
    }

    private func startBreathing() {
        animateBreathCycle()

        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            elapsedSeconds += 1
            if elapsedSeconds >= totalDuration {
                timer?.invalidate()
                onComplete()
            }
        }
    }

    private func animateBreathCycle() {
        phase = .breatheIn
        withAnimation(.easeInOut(duration: breathDuration)) {
            circleScale = 1.0
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + breathDuration) {
            guard elapsedSeconds < totalDuration else { return }
            phase = .breatheOut
            withAnimation(.easeInOut(duration: breathDuration)) {
                circleScale = 0.4
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + breathDuration) {
                guard elapsedSeconds < totalDuration else { return }
                animateBreathCycle()
            }
        }
    }
}
