# ADR 0010: Starting-point catalogue of classic tones

- Status: Proposed
- Date: 2026-12-14
- Effort: S-M (content)

## Context

aurora-rig ships 66 classic pedals with the knob values to dial in. Our assistant has `pedal_knowledge.dart`, but users without the assistant have no starting points.

## Decision

Add a catalogue of starting presets (for example 'clean funk', 'crunch rhythm') expressed in the app's preset format, chosen from the models the Pocket AMP actually has, with tags already filled. A preset is added to the editor, not written to the pedal. The same data feeds the assistant.

## Alternatives considered

- Rely on the assistant only (status quo).
- Import from aurora-rig: the models differ (Cube Baby), so values would not carry over.

## Consequences

- Content work more than code; each preset should be checked by ear on a pedal.
- Names must not imply endorsement by amp or pedal makers.

## Source and licence

aurora-rig is MIT, but its data targets another device, so reuse is limited to ideas and layout. Pocket AMP Tools is GPL-3.0-only, so MIT, Apache-2.0, MPL-2.0 and GPL-3.0 code can be reused with its notice; code without a licence cannot be copied.
