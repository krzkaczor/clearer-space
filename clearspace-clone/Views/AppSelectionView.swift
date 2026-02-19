import SwiftUI
import FamilyControls

struct AppSelectionView: View {
    @Bindable var model: AppBlockingModel
    @State private var showPicker = false

    var body: some View {
        VStack(spacing: 24) {
            if model.isShielded {
                VStack(spacing: 12) {
                    Image(systemName: "shield.checkered")
                        .font(.system(size: 48))
                        .foregroundStyle(.green)

                    Text("Apps are shielded")
                        .font(.title3.bold())

                    Text("\(model.activitySelection.applicationTokens.count) app(s) and \(model.activitySelection.categoryTokens.count) category(ies) blocked")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding()
            } else {
                VStack(spacing: 12) {
                    Image(systemName: "shield.slash")
                        .font(.system(size: 48))
                        .foregroundStyle(.secondary)

                    Text("No apps shielded")
                        .font(.title3.bold())

                    Text("Select apps to require a breathing exercise before using them.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding()
            }

            Button {
                showPicker = true
            } label: {
                Label(model.isShielded ? "Change Apps" : "Select Apps to Block", systemImage: "apps.iphone")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding(.horizontal, 32)
        }
        .familyActivityPicker(isPresented: $showPicker, selection: $model.activitySelection)
        .onChange(of: model.activitySelection) {
            model.saveAndApplyShields()
        }
    }
}
