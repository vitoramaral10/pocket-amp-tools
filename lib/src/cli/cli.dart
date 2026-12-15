// SPDX-License-Identifier: GPL-3.0-only
//
// The command line: the same tools as the MCP server, one command each.

import 'dart:convert';
import 'dart:io';

import '../assistant/tool.dart';
import '../midi/midi_backend.dart';
import 'mcp_server.dart';
import 'pedal_tools.dart';

const String usage = '''
pocket_amp: back up and edit a Pocket AMP from the terminal.

  pocket_amp detect
  pocket_amp backup [FILE]
  pocket_amp list [--file FILE]
  pocket_amp preset get P12 [--file FILE]
  pocket_amp preset set P12 --file FILE --fields '{"volume": 50}' [--out FILE]
  pocket_amp restore FILE [--write]
  pocket_amp mcp [--write]        MCP server on stdin/stdout

Options:
  --write         Allow writing to the pedal (restore, and the MCP server).
                  Without it restore only says what would change.
  --backup-dir D  Where the pedal's presets are saved before a write.
                  Default: the app's folder (Documents/Pocket AMP Tools).
  --verbose       Log what is found on each port to stderr.
''';

/// Runs [args]; returns the exit code. [backend] is made on first use.
Future<int> runCli(
  List<String> args,
  MidiBackend Function() backend, {
  void Function(String)? out,
  void Function(String)? err,
  Stream<String>? stdinLines,
}) async {
  final void Function(String) say = out ?? stdout.writeln;
  final void Function(String) warn = err ?? stderr.writeln;
  final List<String> pos = <String>[];
  final Map<String, String> opt = <String, String>{};
  const Set<String> flags = <String>{'write', 'verbose', 'help'};
  for (int i = 0; i < args.length; i++) {
    final String a = args[i];
    if (a.startsWith('--')) {
      final String k = a.substring(2);
      if (flags.contains(k)) {
        opt[k] = 'true';
      } else if (i + 1 < args.length) {
        opt[k] = args[++i];
      } else {
        warn('--$k needs a value.');
        return 64;
      }
    } else {
      pos.add(a);
    }
  }
  if (pos.isEmpty || opt.containsKey('help') || pos.first == 'help') {
    say(usage);
    return pos.isEmpty && !opt.containsKey('help') ? 64 : 0;
  }
  final bool write = opt.containsKey('write');
  final bool verbose = opt.containsKey('verbose');
  List<AssistantTool> tools() => pedalTools(
    backend(),
    allowWrite: write,
    backupDir: opt['backup-dir'],
    log: verbose ? warn : null,
  );

  if (pos.first == 'mcp') {
    final McpServer server = McpServer(
      tools(),
      prompts: const PedalPrompts(),
      resources: BackupResources(opt['backup-dir'] ?? defaultBackupDir()),
    );
    // Nothing but protocol on stdout; log lines go to stderr.
    await server.serve(
      stdinLines ??
          stdin.transform(utf8.decoder).transform(const LineSplitter()),
      say,
    );
    return 0;
  }

  final (String, Map<String, Object?>)? call = _commandToCall(pos, opt);
  if (call == null) {
    warn(usage);
    return 64;
  }
  try {
    final AssistantTool tool = tools().firstWhere(
      (AssistantTool t) => t.name == call.$1,
    );
    say(toolText(await tool.run(call.$2)));
    return 0;
  } on ToolError catch (e) {
    warn(e.message);
    return 1;
  } on UnsupportedError catch (e) {
    warn('${e.message}');
    return 1;
  }
}

(String, Map<String, Object?>)? _commandToCall(
  List<String> pos,
  Map<String, String> opt,
) {
  Map<String, Object?> file() => <String, Object?>{
    if (opt['file'] != null) 'file': opt['file'],
  };
  switch (pos.first) {
    case 'detect':
      return ('detect', <String, Object?>{});
    case 'backup':
      return ('backup', <String, Object?>{if (pos.length > 1) 'file': pos[1]});
    case 'list':
      return ('list_presets', file());
    case 'restore':
      if (pos.length < 2) {
        return null;
      }
      return (
        'restore',
        <String, Object?>{'file': pos[1], 'write': opt.containsKey('write')},
      );
    case 'preset':
      if (pos.length < 3) {
        return null;
      }
      if (pos[1] == 'get') {
        return ('get_preset', <String, Object?>{...file(), 'preset': pos[2]});
      }
      if (pos[1] == 'set' && opt['file'] != null && opt['fields'] != null) {
        final Object? fields;
        try {
          fields = jsonDecode(opt['fields']!);
        } on FormatException {
          return null;
        }
        return (
          'set_preset',
          <String, Object?>{
            'file': opt['file'],
            'preset': pos[2],
            'fields': fields,
            if (opt['out'] != null) 'out': opt['out'],
          },
        );
      }
  }
  return null;
}
