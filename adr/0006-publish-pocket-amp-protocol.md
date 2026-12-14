# ADR 0006: Publish the Pocket AMP protocol notes

- Status: Accepted (implemented in the protocol notes pull request)
- Date: 2026-12-14
- Effort: S-M

## Context

Every sibling project documents its protocol (Tank-G, BlackBox, IR Box). Here only a summary exists in the README. Documentation would let owners and other tools verify the app and cross-check against the Tank-G and BlackBox documents, which share the M-EFCS framing.

## Decision

Add `PROTOCOL.md` at the repository root (`docs/` is the built website, which is replaced on every build) covering what the app already uses: packet framing and checksum, the preset layout (92 bytes), the EQ table, live edit commands, IR and amp uploads, the BLE GATT service, and the update protocol summary. Mark each item as *measured on a Pocket AMP* or *inferred*.

## Alternatives considered

- Keep the code as the only documentation: slower for contributors.

## Consequences

- Privacy rule: nothing from the private firmware work (custom firmware, EQ variants, official `.fwsc` contents, the private repository's notes) goes in. Only what the public code already does.
- Must be kept in step with `lib/src/presets/mefcs.dart` and the write guard; add a pointer in CONTRIBUTING.

## Source and licence

Own material. Format inspiration from mvave-blackbox-ble (CC-BY-SA-4.0, do not copy text). Pocket AMP Tools is GPL-3.0-only, so MIT, Apache-2.0, MPL-2.0 and GPL-3.0 code can be reused with its notice; code without a licence cannot be copied.
