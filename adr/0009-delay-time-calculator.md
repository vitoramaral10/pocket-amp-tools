# ADR 0009: Delay time calculator and tap tempo

- Status: Proposed
- Date: 2026-12-14
- Effort: S (after measuring)

## Context

mvave-blackbox-edit offers tap tempo that converts BPM to delay milliseconds, and delaycalc-mvave is a calculator for the knob value. The delay knob in the Pocket AMP editor is a 0 to 100 value with no time shown.

## Decision

If the delay model's knob maps to time in a measurable way, show the time next to the knob and add a tap tempo that sets it. If the mapping differs by model, show it only for models where it was measured.

## Alternatives considered

- Leave the knob as it is.

## Consequences

- First step is to measure the knob-to-time curve per delay model on a pedal; without it the display would be misleading.
- Small UI change once measured.

## Source and licence

MIT code in mvave-blackbox-edit can be reused after the mapping is measured; delaycalc-mvave has no licence. Pocket AMP Tools is GPL-3.0-only, so MIT, Apache-2.0, MPL-2.0 and GPL-3.0 code can be reused with its notice; code without a licence cannot be copied.
