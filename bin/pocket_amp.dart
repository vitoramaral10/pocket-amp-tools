// SPDX-License-Identifier: GPL-3.0-only
//
// Command line and MCP server for the Pocket AMP. Pure Dart, no Flutter:
// run it with `dart run bin/pocket_amp.dart ...` or compile it with
// `dart compile exe bin/pocket_amp.dart`.

import 'dart:async';
import 'dart:io';

import 'package:pocket_amp_tools/src/cli/cli.dart';
import 'package:pocket_amp_tools/src/midi/desktop_backend.dart';

Future<void> main(List<String> args) async {
  // Plugins such as the D-Bus client can fail in a future nobody awaits (no
  // Bluetooth service on a server). The tool that asked still gets its own
  // answer; this only keeps the process, and the MCP session, alive.
  await runZonedGuarded(
    () async => exitCode = await runCli(args, desktopBackend),
    (Object e, StackTrace s) => stderr.writeln('Ignored: $e'),
  );
}
