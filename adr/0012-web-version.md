# ADR 0012: Browser version with Web MIDI

- Status: Proposed
- Date: 2026-12-14
- Effort: L

## Context

Onyx's Web Editor, Pendel's installer and blackbox-edit run in the browser with no install. Web MIDI works in Chrome and Edge on desktop and Android; it does not exist in Safari or on iOS.

## Decision

Not recommended now. A Flutter web build would need a new MIDI backend (Web MIDI), no file system access for the library and backups beyond downloads, and would duplicate testing across five platforms.

## Alternatives considered

- Flutter web with a Web MIDI backend.
- Separate JavaScript editor: rejected, a second code base.
- Stay native (status quo).

## Consequences

- Revisit only if ChromeOS or tablet users ask, or if install friction proves to be a barrier.

## Source and licence

Ideas only (GPL-3.0 and MIT projects). Pocket AMP Tools is GPL-3.0-only, so MIT, Apache-2.0, MPL-2.0 and GPL-3.0 code can be reused with its notice; code without a licence cannot be copied.
