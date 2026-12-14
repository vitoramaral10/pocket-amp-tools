# ADR 0007: Expose the pedal tools as an MCP server and command line

- Status: Proposed
- Date: 2026-12-14
- Effort: M-L

## Context

The in-app assistant already has tools to read and edit presets, list the library and fill slots. mefcs-mcp (MIT) and openvave (MIT) expose a Tank-G the same way to Claude Desktop, Claude Code and others, with TONE3000 install in one step.

## Decision

Add a headless entry point (a Dart executable sharing `lib/src/presets`, `library` and `midi`) that speaks MCP over stdio and a small CLI (`detect`, `backup`, `restore`, `preset get/set`). The same safety model applies: nothing is written without an explicit flag (`--write`, as in openvave's `--unsafe`), an automatic backup comes first, and the write guard stays in the path.

## Alternatives considered

- Keep the assistant GUI-only (status quo).
- A Python wrapper around the app: rejected, two runtimes.

## Consequences

- Needs the MIDI backends and file locations to work without Flutter's UI binding; some code may depend on Flutter packages and must be split.
- A second way to write to the pedal enlarges the review surface; the write guard must be shared, not copied.
- Release builds for one more artifact.

## Source and licence

Tool list and safety wording can be reused (both MIT, keep their notices). Do not copy their transports, which are Windows-only or BLE-specific to the Tank-G. Pocket AMP Tools is GPL-3.0-only, so MIT, Apache-2.0, MPL-2.0 and GPL-3.0 code can be reused with its notice; code without a licence cannot be copied.
