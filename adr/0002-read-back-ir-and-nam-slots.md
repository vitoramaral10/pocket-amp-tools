# ADR 0002: Read IR and amp captures back from the pedal and restore per-slot models

- Status: Proposed
- Date: 2026-12-14
- Effort: M

## Context

The library sends IRs and A2 `.nam` captures to the 20 CAB and 20 AMP slots, but the app cannot get a slot's content back, and a slot overwritten by mistake cannot return to the previous or factory model. multifx-editor exports a slot's IR as WAV and restores the previous or factory model, keeping a copy of each slot before writing; mvave-irbox-tools dumps IRs as WAV.

## Decision

Before every IR or amp upload, read the target slot and keep a copy in the backups folder. Add **Save from pedal** (IR as the pedal's WAV format, capture as `.nam` when the pedal's format allows it) and **Restore previous** per slot. A factory restore is offered only if the app can obtain the original model without shipping M-VAVE files.

## Alternatives considered

- Keep the app write-only for slots (status quo).
- Raw flash copy of the slot area only: works for backup but is not a usable file.

## Consequences

- Depends on whether the Pocket AMP lets the app read these areas. This must be measured on a pedal before the work starts; if reading is not possible the ADR is withdrawn.
- Reads must go through the existing write guard's allow-list of packet shapes.
- Do not distribute factory models (they belong to M-VAVE).

## Source and licence

Ideas, plus the WAV layout from mvave-irbox-tools (MIT) if useful. multifx-editor is GPL-3.0. Pocket AMP Tools is GPL-3.0-only, so MIT, Apache-2.0, MPL-2.0 and GPL-3.0 code can be reused with its notice; code without a licence cannot be copied.
