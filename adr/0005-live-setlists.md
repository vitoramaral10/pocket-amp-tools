# ADR 0005: Setlists in the Live section

- Status: Accepted (implemented in the setlists pull request)
- Date: 2026-12-14
- Effort: S-M

## Context

Live shows large preset buttons filtered by tags, but a gig needs an ordered list of presets (the songs), not a filter. cubecontrol-app (Cube Baby) offers setlists and aurora-rig a stage mode.

## Decision

Add named setlists: an ordered list of preset slots with an optional note per entry. Live can show a setlist instead of the filtered grid, with next/previous. Setlists are stored in `preset-details.json` itself (a `setlists` key, so one atomic file) and sync as one `setlists` item between devices through the existing sync channel (validated like any received file).

In a setlist the arrows, Previous and Next step through its songs in order; a preset may appear twice. The limits are 50 setlists of 200 songs, notes of 200 characters.

## Alternatives considered

- Use tags as setlists (status quo): no order, no per-song note.
- A/B/C live banks as in cubecontrol-app: later, if setlists prove useful.

## Consequences

- Sync must validate the new file (`SyncData` already checks names, extensions and content).
- Setlists refer to slots, not sounds: if a slot is rewritten the entry points to the new sound; document this.

## Source and licence

Ideas only: cubecontrol-app has no clear licence, aurora-rig is MIT. Pocket AMP Tools is GPL-3.0-only, so MIT, Apache-2.0, MPL-2.0 and GPL-3.0 code can be reused with its notice; code without a licence cannot be copied.
