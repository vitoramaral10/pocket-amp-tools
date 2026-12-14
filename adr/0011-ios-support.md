# ADR 0011: iOS support

- Status: Proposed
- Date: 2026-12-14
- Effort: M

## Context

The app runs on Windows, macOS, Linux and Android. TBBR ships an iOS editor over Bluetooth. `flutter_midi_command` and `universal_ble` both support iOS.

## Decision

Not decided. If there is demand, add an iOS target limited to Bluetooth and USB-MIDI through CoreMIDI, with no firmware update (USB only, as today on BLE).

## Alternatives considered

- Stay without iOS (status quo).
- A web version: see ADR 0012.

## Consequences

- Needs an Apple developer account and distribution through TestFlight or the App Store, which conflicts with the project's open, F-Droid-and-GitHub distribution.
- Cannot be tested without a device owner.
- Recommendation: wait for a request and a tester.

## Source and licence

Nothing to copy. Pocket AMP Tools is GPL-3.0-only, so MIT, Apache-2.0, MPL-2.0 and GPL-3.0 code can be reused with its notice; code without a licence cannot be copied.
