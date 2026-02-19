import ManagedSettings
import ManagedSettingsUI
import UIKit

class ShieldConfigurationExtension: ShieldConfigurationDataSource {
    override func configuration(shielding application: Application) -> ShieldConfiguration {
        makeConfiguration()
    }

    override func configuration(shielding application: Application, in category: ActivityCategory) -> ShieldConfiguration {
        makeConfiguration()
    }

    override func configuration(shielding webDomain: WebDomain) -> ShieldConfiguration {
        makeConfiguration()
    }

    override func configuration(shielding webDomain: WebDomain, in category: ActivityCategory) -> ShieldConfiguration {
        makeConfiguration()
    }

    private func makeConfiguration() -> ShieldConfiguration {
        let iconImage = UIImage(systemName: "wind")?
            .withConfiguration(UIImage.SymbolConfiguration(pointSize: 48, weight: .medium))
            .withTintColor(
                UIColor(red: 0.35, green: 0.78, blue: 0.80, alpha: 1.0),
                renderingMode: .alwaysOriginal
            )

        return ShieldConfiguration(
            backgroundBlurStyle: .systemUltraThinMaterial,
            backgroundColor: UIColor(white: 0.0, alpha: 0.15),
            icon: iconImage,
            title: ShieldConfiguration.Label(
                text: "Pause & Breathe",
                color: UIColor(white: 1.0, alpha: 0.95)
            ),
            subtitle: ShieldConfiguration.Label(
                text: "A 30-second breathing exercise is all it takes.",
                color: UIColor(white: 1.0, alpha: 0.65)
            ),
            primaryButtonLabel: ShieldConfiguration.Label(
                text: "Begin Exercise",
                color: .white
            ),
            primaryButtonBackgroundColor: UIColor(red: 0.13, green: 0.35, blue: 0.42, alpha: 1.0),
            secondaryButtonLabel: ShieldConfiguration.Label(
                text: "Not Now",
                color: UIColor(white: 1.0, alpha: 0.45)
            )
        )
    }
}
