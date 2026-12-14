# ADR 0001: Copy, swap and move presets between slots

- Status: Accepted (implemented in #121)
- Date: 2026-12-14
- Effort: S-M

## Context

The preset editor edits P01 to P80 one slot at a time. Moving a good sound to another slot, or reordering a set for a gig, means retyping it or going through a backup file by hand. multifx-editor (Tank-G, GPL-3.0) offers save-to-another-slot and swap; openvave (Tank-G, MIT) has `preset copy`, `swap` and `import`.

## Decision

Add **Copy to…**, **Swap with…** and **Move to…** on a preset, plus drag and drop in the list. The operation happens on the in-memory session (`preset_session.dart`) using the same plain-field preset model the backup JSON already uses, so nothing new is stored until the user presses **Write to pedal**, and the existing write guard and read-back apply unchanged. Preset details (name, tags, rating) travel with the preset; the user is asked whether the destination's details are replaced. The assistant gets matching tools.

Move inserts the preset at the target and shifts the ones in between by one, so none is lost; dragging a preset onto another in the list does a move. Copy asks whether the destination's details are replaced; swap and move always carry them.

## Alternatives considered

- Only expose it through backup files (status quo): no work, but clumsy.
- Write to the pedal immediately on copy: rejected, it breaks the rule that nothing is stored until Write.

## Consequences

- Small change in `lib/src/presets/` and `lib/src/ui/presets_page.dart`; needs tests against `test/support/fake_pedal.dart`.
- Edge cases: slot 80 and pedals on older firmware without an EQ table (copy the EQ only when both ends have one).

## Source and licence

Ideas only. multifx-editor is GPL-3.0 and openvave is MIT; no code needs to be copied. Pocket AMP Tools is GPL-3.0-only, so MIT, Apache-2.0, MPL-2.0 and GPL-3.0 code can be reused with its notice; code without a licence cannot be copied.
