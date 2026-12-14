# ADR 0004: Translate the app interface to Portuguese (Brazil)

- Status: Proposed
- Date: 2026-12-14
- Effort: M

## Context

The app is English only. The website already has a Portuguese version (`docs/pt-br`), and most neighbouring projects with Brazilian authors ship Portuguese (multifx-editor: EN and PT-BR; aurora-rig: PT, EN and ES).

## Decision

Move all UI strings to Flutter's `gen-l10n` (ARB files), ship English and `pt_BR`, follow the system language with a setting to override. The assistant's system prompt and the pedal-knowledge text stay in English; the assistant answers in the user's language. Strings in logs and the bug-report text stay English so reports remain readable.

## Alternatives considered

- Community translations without l10n infrastructure: not maintainable.
- Spanish too: later, once the pipeline exists.

## Consequences

- One-off cost to extract strings; every new string needs an ARB entry afterwards (add a CI check).
- Layout tests in `test_screens/` must also run in Portuguese because strings are longer.

## Source and licence

Nothing to copy. Pocket AMP Tools is GPL-3.0-only, so MIT, Apache-2.0, MPL-2.0 and GPL-3.0 code can be reused with its notice; code without a licence cannot be copied.
