# Project guidance for coding agents

## Project purpose

Little Day is a SwiftUI wellbeing companion. Its current home screen supports English, Spanish, and French, with an in-app language selector.

## Before changing code

- Read `README.md` for the current project layout and run instructions.
- Read `translation.md` before editing user-facing copy or localization resources.
- Preserve the existing visual identity and working behavior unless the task asks for a change.
- Keep UI text localized. Do not introduce new user-facing strings directly in Swift views.

## Localization workflow

- Use stable, descriptive keys in `LocaleBloomApp/Resources/<locale>.lproj/Localizable.strings`.
- Keep the same key set in each supported locale: `en`, `es`, and `fr`.
- Update all supported translations when adding or changing a key.
- Treat English copy in `translation.md` as the meaning reference, and keep translations natural rather than word-for-word.
- Preserve punctuation, accents, and intentional line breaks. Escape quotes and backslashes using `.strings` syntax.
- Do not rename or remove a localization key without updating every locale and every SwiftUI use.

## SwiftUI changes

- Prefer the existing view and state patterns in `HomeView.swift`.
- Keep accessibility labels and selected-state traits accurate for interactive controls.
- Avoid adding dependencies for simple UI or localization changes.
- Keep language preference stored locally on the device.

## Verification

- Build the `LocaleBloomApp` scheme for an iOS Simulator after code or project-setting changes when the local Xcode environment allows it.
- Review all three `.strings` files for matching keys and valid property-list strings syntax after localization edits.
- Report build or simulator limitations clearly; do not claim a simulator launch unless it was observed.
