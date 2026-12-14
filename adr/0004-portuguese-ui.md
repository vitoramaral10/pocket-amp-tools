# ADR 0004: Internationalise the app, starting with Portuguese (Brazil), Spanish and English

- Status: Accepted, in progress (every screen is translated; the messages that services build outside widgets remain)
- Date: 2026-12-14
- Effort: M

## Context

The app is English only. The website already has a Portuguese version (`docs/pt-br`), and most neighbouring projects with Brazilian authors ship Portuguese (multifx-editor: EN and PT-BR; aurora-rig: PT, EN and ES).

## Decision

Move all UI strings to Flutter's `gen-l10n` (ARB files) and make the app properly internationalised, not just translated once: English is the template, with Portuguese (Brazil, `pt`) and Spanish (`es`) first, and a new language is one more ARB file. The app follows the system language, with a **Settings → Language** choice to override it; a language the app does not have falls back to English. The assistant's system prompt and the pedal-knowledge text stay in English; the assistant answers in the user's language. Strings in logs and the bug-report text stay English so reports remain readable.

## Alternatives considered

- Community translations without l10n infrastructure: not maintainable.
- Portuguese only, Spanish later: rejected on the owner's request; the pipeline is the same, so all three start together.
- A hand-written string table without `gen-l10n`: no plural or placeholder checking.

## Consequences

- One-off cost to extract strings; every new string needs an ARB entry in each language afterwards. CI regenerates the localizations and fails if they differ from what is committed, and a test fails when a language lacks a text of English or changes its placeholders.
- The move is done section by section, so the app is a mix until it ends. `context.l10n` falls back to English when nothing provides the delegates, so widgets under test need no change. Done: navigation, Live, setlists, Library (files, slots, dialogs), Backups, Sync, TONE3000, the home page (pedal bar, Firmware section, update dialogs, preset flows), onboarding, the assistant panel, Bluetooth pairing, the Settings cards (assistant, updates, log), Presets (the editor, its menu, dialogs and shortcuts, and the name, label and rating editor), the Settings page's own cards (editor, zoom, language). To do: the status messages built outside widgets.
- Layout tests in `test_screens/` must also run in Portuguese and Spanish because strings are longer; the converted sections are already checked at phone width in both.

## Source and licence

Nothing to copy. Pocket AMP Tools is GPL-3.0-only, so MIT, Apache-2.0, MPL-2.0 and GPL-3.0 code can be reused with its notice; code without a licence cannot be copied.
