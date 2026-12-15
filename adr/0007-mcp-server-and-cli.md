# ADR 0007: Expose the pedal tools as an MCP server and command line

- Status: Accepted, implemented for presets (firmware updates, library and TONE3000 are not in it)
- Date: 2026-12-14
- Effort: M-L

## Context

The in-app assistant already has tools to read and edit presets, list the library and fill slots. mefcs-mcp (MIT) and openvave (MIT) expose a Tank-G the same way to Claude Desktop, Claude Code and others, with TONE3000 install in one step.

## Decision

Add a headless entry point (a Dart executable sharing `lib/src/presets`, `library` and `midi`) that speaks MCP over stdio and a small CLI (`detect`, `backup`, `restore`, `preset get/set`). The same safety model applies: nothing is written without an explicit flag (`--write`, as in openvave's `--unsafe`), an automatic backup comes first, and the write guard stays in the path.

## What was built

`bin/pocket_amp.dart`, pure Dart (`dart run`, or `dart compile exe`), with the code in `lib/src/cli/`. One list of tools, `pedalTools`, backs both the command line and the MCP server (`detect`, `backup`, `list_presets`, `get_preset`, `set_preset`, `restore`), so the two cannot disagree.

The MCP server (JSON-RPC 2.0 over stdio) covers the 2025-11-25 specification apart from what is listed under "left out": tools with `outputSchema` and `structuredContent`, progress, cancellation, paging, tasks (`tasks/get`, `result`, `list`, `cancel`, status notifications), prompts (the five jobs people ask for, with the safety rules in their text), the backups as resources and resource templates, completions for preset names and file names, and logging. Tool annotations carry `readOnlyHint` and `destructiveHint`, and a failing tool answers with `isError` so the model can correct itself. Progress, cancellation and logging reach a tool through a `ToolContext` found in the zone (`ToolContext.current`), so the in-app assistant, which calls the same tools, needs no change.

Left out on purpose: HTTP transports and OAuth (the pedal is local, and a network service that can write flash is not a default); `elicitation`, `sampling` and `roots` (the yes for a write is the `--write` flag, outside the conversation, which no model or client can grant to itself, and the server never needs the client's model); subscriptions to one resource and `list_changed` for tools and prompts (the lists are fixed, and a new backup already sends `resources/list_changed`); images, audio, binary content and icons.

Safety, as decided:

- Writing is off unless the process was started with `--write`. A tool argument cannot switch it on, so a model cannot enable it on its own. `restore` then also needs `write=true`; without it, it only says which presets would change.
- Before a write, the pedal's bank is read and saved to a file (the app's backup folder by default, so it shows in the app's list), and only the presets that differ from that read are written. If the pedal changed in between, nothing is written.
- `set_preset` edits a backup file and saves a new one; it never touches the pedal.
- A write that has begun is finished: `notifications/cancelled` and `tasks/cancel` are refused from the moment `restore` starts writing, so the pedal is never left half written. Reading, waiting in the queue and the preview can be cancelled at any time. Refusing `tasks/cancel` departs from the task specification, which only excludes tasks that already ended; it is deliberate.
- The write guard is not copied: the command line uses the same `PresetSession`, so every packet goes through `checkOutgoing`.

To make this possible, what the command line needs was split from Flutter: detection and `OtaLink` moved to `pedal_detect.dart` (`PedalUpdater` extends `PedalDetector`), `MidiBackend.forPlatform` became `platformBackend()` for the app and `desktopBackend()` for the command line, the app's kept copies moved from `PresetService` to `KeptBackups` (the only part that needs `path_provider`), and the tool types moved to `assistant/tool.dart`. A test walks the imports of `bin/pocket_amp.dart` and fails if a Flutter library gets in.

Not done: macOS (its MIDI is a Flutter plugin), firmware update, library and TONE3000 tools, and a release artifact for the executable. The preset layer was exercised against the simulated pedal; the command line itself has not been run on a real pedal.

## Alternatives considered

- Keep the assistant GUI-only (status quo).
- A Python wrapper around the app: rejected, two runtimes.

## Consequences

- Needs the MIDI backends and file locations to work without Flutter's UI binding; some code may depend on Flutter packages and must be split.
- A second way to write to the pedal enlarges the review surface; the write guard must be shared, not copied.
- Release builds for one more artifact (not added yet).

## Source and licence

Tool list and safety wording can be reused (both MIT, keep their notices). Do not copy their transports, which are Windows-only or BLE-specific to the Tank-G. Pocket AMP Tools is GPL-3.0-only, so MIT, Apache-2.0, MPL-2.0 and GPL-3.0 code can be reused with its notice; code without a licence cannot be copied.
