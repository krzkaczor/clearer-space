import SwiftUI

struct UnlockDurationView: View {
    let onDurationSelected: (Int) -> Void

    private let durations = [2, 5, 10]

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 64))
                .foregroundStyle(.green)

            Text("Great job!")
                .font(.largeTitle.bold())

            Text("How long would you like to use the app?")
                .font(.body)
                .foregroundStyle(.secondary)

            VStack(spacing: 16) {
                ForEach(durations, id: \.self) { minutes in
                    Button {
                        onDurationSelected(minutes)
                    } label: {
                        Text("\(minutes) minutes")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                }
            }
            .padding(.horizontal, 48)

            Spacer()
        }
    }
}
