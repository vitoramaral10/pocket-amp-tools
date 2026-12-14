# ADR 0008: On-screen tuner using the pedal's USB audio

- Status: Proposed
- Date: 2026-12-14
- Effort: M-L

## Context

multifx-editor shows a tuner (note, cents, string lights) from the pedal's USB audio interface. The Pocket AMP already has a tuner on the device, so the benefit is mostly a bigger display for stage or rehearsal.

## Decision

Not decided. If done, capture the pedal's USB audio input, run a pitch detector and show note and cents in a Live-style large display, with the pedal's output muted by the pedal's own tuner mode, not by the app.

## Alternatives considered

- Skip it (the pedal has a tuner).
- Reuse the on-device tuner from the screen only.

## Consequences

- Needs cross-platform audio capture (Android, Windows, macOS, Linux) and a DSP implementation; this is the largest of the proposed UI features for the least safety-critical value.
- Recommendation: park until users ask.

## Source and licence

Idea only (multifx-editor, GPL-3.0). Pocket AMP Tools is GPL-3.0-only, so MIT, Apache-2.0, MPL-2.0 and GPL-3.0 code can be reused with its notice; code without a licence cannot be copied.
