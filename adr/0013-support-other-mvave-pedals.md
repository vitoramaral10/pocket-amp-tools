# ADR 0013: Support other M-VAVE pedals (Tank-G, BlackBox, Tank Mini, IR Box, Cube Baby)

- Status: Proposed (recommendation: do not start without the hardware)
- Date: 2026-12-14
- Effort: L per pedal

## Context

Pocket AMP Tools only supports the Pocket AMP. Most of the activity around M-VAVE pedals is on the siblings: Tank-G and Tank-B (UltraRig, multifx-editor, mefcs-mcp, openvave), BlackBox / Donner Pocket X (TBBR, blackbox-edit, mvave-blackbox-linux), Tank Mini, IR Box (mvave-irbox-tools) and Cube Baby (aurora-rig, cubebaby-editor). The audience is much larger than the Pocket AMP's.

`lib/src/presets/mefcs.dart` already speaks the subset of the M-EFCS editor protocol that the app needs (`00 59 <22|23> ...`), the same family that BlackBox, Tank-G and IR Box use, and open documentation exists (MIT and GPL-3.0 projects) to cross-check against.

## Decision

Do **not** add support for another pedal until all of these hold for that pedal:

1. A maintainer or a trusted tester has the pedal and can run measurements on it.
2. Its preset layout, address map and write limits are measured, not only copied from another project's notes.
3. The write guard (`write_guard.dart`) has an allow-list of packet shapes for it, and tests against a simulated pedal (`test/support/fake_pedal.dart`) cover every write.
4. The README's safety promise ("refuses to do harm") is still true for it.

If those hold, the preferred first target is the one with the best open documentation and a tester, and support starts **read-only** (detect, back up), then live edit, then writes, each as its own release. Firmware update is out of scope for other pedals: the app's update checks are specific to the Pocket AMP.

## Alternatives considered

- **Stay Pocket AMP only (status quo).** Keeps the safety claim simple, but forgoes most of the potential audience.
- **Generic M-EFCS editor driven by per-pedal profiles.** Attractive, but the profiles still need measuring on hardware, and a generic layer risks weakening the write guard.
- **Point users to the existing editors for other pedals.** Costs nothing, and several of them are good.

## Consequences

- Each pedal brings its own preset layout, write limits and risks, so the effort is large and repeated per device.
- Without the device the safety checks cannot be verified; copying layouts from other projects is not enough for a tool that writes to flash.
- Licences: MIT, Apache-2.0, MPL-2.0 and GPL-3.0 sources can be reused with their notices. UltraRig, mvave-re and cubecontrol-app have no clear licence and must not be copied; only behaviour measured on the user's own pedal can be used.
- The name, the README and the website say "Pocket AMP" everywhere; broadening would also mean a naming and scope decision.
- Not recommended before ADRs 0001 to 0007 are settled, since several of them (copy/swap presets, slot read-back, protocol notes) would be reused by other pedals.
