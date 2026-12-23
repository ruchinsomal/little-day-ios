# Little Day

Little Day is a SwiftUI wellbeing companion with a calm home screen and an in-app language selector for English, Spanish, and French. The project includes localized `.strings` resources and keeps the selected language on the device.

## Project layout

- `LocaleBloomApp/MyApp.swift` — app entry point
- `LocaleBloomApp/HomeView.swift` — home screen, language selector, and view state
- `LocaleBloomApp/ContentView.swift` — starter view retained in the Xcode project
- `LocaleBloomApp/Resources/<locale>.lproj/Localizable.strings` — runtime translations
- `translation.md` — readable copy and translation reference
- `AGENTS.md` — guidance for AI coding agents working in this repository

## Open and run

Open `LocaleBloomApp.xcodeproj` in Xcode, choose the `LocaleBloomApp` scheme and an iPhone simulator, then run. The target’s Xcode project configuration is the source of truth for its bundle identifier and build settings.

## Localization notes

Keep localization keys aligned across all supported `.strings` files. Before changing user-facing text, review `translation.md` and update all three locales together. Follow `AGENTS.md` for the project’s editing and verification conventions.

## Possible next steps

- Add working journal and mood check-in flows
- Review accessibility and right-to-left language support
- Add screenshots and a short demo GIF
- Add an automated check for missing or extra localization keys
