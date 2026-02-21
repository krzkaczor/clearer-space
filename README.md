# Clear Space Clone

An iOS app that promotes mindful phone usage by requiring a 30-second breathing exercise before accessing blocked apps. Instead of hard-blocking distractions, it introduces intentional friction — giving you a moment to pause and decide if you really need that app right now.

## How It Works

1. **Select apps to block** — Pick specific apps or entire categories using the native iOS app picker
2. **Shield activates** — When you try to open a blocked app, a custom shield appears
3. **Breathe first** — Complete a 30-second guided breathing exercise with animated visual cues
4. **Temporary unlock** — Choose an unlock window (2, 5, or 10 minutes), after which the shield automatically reactivates

## Tech Stack

- **SwiftUI** with `@Observable` (iOS 17+)
- **FamilyControls** — System-level app authorization
- **ManagedSettings** — Enforces app restrictions via shields
- **DeviceActivity** — Schedules automatic re-shielding
- **App Extensions** — Shield UI customization, shield action handling, and device activity monitoring

## Project Structure

```
clearspace-clone/
├── clearspace-clone/               # Main app
│   ├── Models/                     # Observable state (AppBlockingModel)
│   ├── Services/                   # Authorization, notifications, shield & schedule management
│   ├── Views/                      # Onboarding, app selection, breathing exercise, unlock duration
│   └── Shared/                     # Constants, shared UserDefaults
├── DeviceActivityMonitorExtension/ # Re-applies shields when unlock timer expires
├── ShieldActionExtension/          # Handles tap on shield → triggers breathing flow
└── ShieldConfigurationExtension/   # Customizes the blocking shield appearance
```

## Prerequisites

- Xcode 16+
- iOS 17+ deployment target
- Apple Developer account (required for FamilyControls entitlement)

## Getting Started

```bash
open clearspace-clone.xcodeproj
```

Select your target device or simulator and run (Cmd+R). The app requires the **FamilyControls** capability, so ensure your provisioning profile includes it.

## License

MIT
