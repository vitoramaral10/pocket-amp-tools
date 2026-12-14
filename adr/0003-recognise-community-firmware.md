# ADR 0003: Recognise community firmware and guide the user back to the official one

- Status: Proposed
- Date: 2026-12-14
- Effort: S

## Context

Open firmware now exists for this pedal (Onyx, Pendel, Icarus and others). A pedal running one reports a different identity, so today it is treated as an unknown device. The firmware update refuses unknown pedals on purpose (see README, safety checks), but the user gets no explanation and no way forward.

## Decision

Keep a small list of known community firmware identities. When one is detected, say plainly what it is, switch the app to read-only for presets that the foreign firmware does not share, and explain how to return to the official firmware (that firmware's own installer, then the app's normal flow). The update path stays closed for them: no loosening of the loader-hash, product or identity checks.

## Alternatives considered

- Do nothing (status quo): users get a confusing refusal.
- Support writing to community firmware: rejected, different layouts and no measurements.

## Consequences

- Needs each firmware's identity string, taken from its README or installer, or from a user's log.
- Wording must not imply support or endorsement.
- Cheap and safe: it only changes messages and the detection table.

## Source and licence

Ideas only (Onyx Web Editor's *Restore Factory Firmware* is the reference flow). Onyx, Pendel and Icarus are GPL-3.0. Pocket AMP Tools is GPL-3.0-only, so MIT, Apache-2.0, MPL-2.0 and GPL-3.0 code can be reused with its notice; code without a licence cannot be copied.
