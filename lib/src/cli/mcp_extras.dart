// SPDX-License-Identifier: GPL-3.0-only
//
// What the MCP server offers besides tools: prompts (ready-made, safe ways to
// ask for the usual jobs), and the backups in the app's folder as resources.

import 'dart:convert';
import 'dart:io';

import '../presets/mefcs.dart' show presetCount;
import '../presets/preset_backup.dart';
import 'pedal_tools.dart';

/// A protocol error with the JSON-RPC code MCP assigns to it.
class McpError implements Exception {
  const McpError(this.code, this.message, [this.data]);
  final int code;
  final String message;
  final Object? data;
  @override
  String toString() => message;
}

String _slot(int id) => 'P${(id + 1).toString().padLeft(2, '0')}';

List<String> _presetNames(String prefix) => <String>[
  for (int i = 0; i < presetCount; i++)
    if (_slot(i).toLowerCase().startsWith(prefix.toLowerCase())) _slot(i),
];

class _Arg {
  const _Arg(this.name, this.description, {this.required = true});
  final String name;
  final String description;
  final bool required;
}

class _Prompt {
  const _Prompt(this.name, this.title, this.description, this.args, this.text);
  final String name;
  final String title;
  final String description;
  final List<_Arg> args;
  final String Function(Map<String, String> a) text;
}

const String _safety =
    'Rules: reading the pedal is always fine. Never write to the pedal '
    'without showing the person what changes and getting their yes. Writing '
    'only works if they started this server with --write; if restore says it '
    'is off, tell them, do not look for a way around it.';

String _fileHint(Map<String, String> a) => a['file'] == null
    ? 'Read the pedal.'
    : 'Use the backup file ${a['file']} instead of the pedal.';

final List<_Prompt> _prompts = <_Prompt>[
  _Prompt(
    'back-up-pedal',
    'Back up the pedal',
    'Saves all 80 presets and the EQ to a file before anything is changed.',
    const <_Arg>[],
    (Map<String, String> a) =>
        'Back up my Pocket AMP. Call detect to confirm which pedal is '
        'connected, then backup, and tell me the file it was saved to and '
        'which pedal it came from. Change nothing on the pedal.',
  ),
  _Prompt(
    'explain-preset',
    'Explain a preset',
    'Describes what a preset does, block by block, in plain words.',
    const <_Arg>[
      _Arg('preset', 'P01 to P80'),
      _Arg(
        'file',
        'A backup file to read instead of the pedal',
        required: false,
      ),
    ],
    (Map<String, String> a) =>
        'Explain preset ${a['preset']} of my Pocket AMP in plain words: the '
        'order of the blocks, which are on, the model in each and what the '
        'knobs are set to, and what kind of sound that gives. '
        '${_fileHint(a)} Use get_preset. Change nothing.',
  ),
  _Prompt(
    'compare-presets',
    'Compare two presets',
    'Says what differs between two presets.',
    const <_Arg>[
      _Arg('a', 'First preset, P01 to P80'),
      _Arg('b', 'Second preset, P01 to P80'),
      _Arg(
        'file',
        'A backup file to read instead of the pedal',
        required: false,
      ),
    ],
    (Map<String, String> a) =>
        'Compare presets ${a['a']} and ${a['b']} of my Pocket AMP: what is '
        'the same, what differs (chain order, blocks on or off, models, '
        'knobs, EQ), and what I would hear. ${_fileHint(a)} Use get_preset '
        'for each. Change nothing.',
  ),
  _Prompt(
    'tone-for-song',
    'Shape a preset for a song',
    'Edits a copy of a preset toward a song or a sound, and previews it.',
    const <_Arg>[
      _Arg('song', 'The song, artist or sound to aim for'),
      _Arg('preset', 'The preset to start from, P01 to P80'),
      _Arg(
        'file',
        'The backup file to edit; take one with back-up-pedal first',
      ),
    ],
    (Map<String, String> a) =>
        'I want my Pocket AMP to sound like "${a['song']}". Start from '
        '${a['preset']} in ${a['file']}: read it with get_preset, say what you '
        'would change and why, then apply it with set_preset, which edits a '
        'new copy of the file and never touches the pedal. Show me what '
        'changed. Then stop and ask me; do not call restore with write=true '
        'until I say so. $_safety',
  ),
  _Prompt(
    'safe-restore',
    'Send a backup to the pedal, carefully',
    'Previews what a backup would change, asks, then writes.',
    const <_Arg>[_Arg('file', 'The backup file to send')],
    (Map<String, String> a) =>
        'Send ${a['file']} to my Pocket AMP. First call restore with '
        'write=false and tell me which presets would change. Wait for my '
        'yes. Only then call restore with write=true, and tell me where the '
        'copy of the previous presets was saved. $_safety',
  ),
];

/// The prompts of the server.
class PedalPrompts {
  const PedalPrompts();

  List<Map<String, Object?>> list() => <Map<String, Object?>>[
    for (final _Prompt p in _prompts)
      <String, Object?>{
        'name': p.name,
        'title': p.title,
        'description': p.description,
        'arguments': <Object?>[
          for (final _Arg a in p.args)
            <String, Object?>{
              'name': a.name,
              'description': a.description,
              'required': a.required,
            },
        ],
      },
  ];

  Map<String, Object?> get(String name, Map<String, Object?> given) {
    final _Prompt p = _prompts.firstWhere(
      (_Prompt p) => p.name == name,
      orElse: () => throw McpError(-32602, 'Unknown prompt: $name'),
    );
    final Map<String, String> a = <String, String>{
      for (final MapEntry<String, Object?> e in given.entries)
        e.key: '${e.value}',
    };
    for (final _Arg arg in p.args) {
      if (arg.required && (a[arg.name] ?? '').trim().isEmpty) {
        throw McpError(-32602, 'Missing argument "${arg.name}" for $name');
      }
    }
    for (final String k in <String>['preset', 'a', 'b']) {
      if (a.containsKey(k) && p.args.any((_Arg x) => x.name == k)) {
        try {
          a[k] = _slot(parsePresetId(a[k]));
        } on Object catch (e) {
          throw McpError(-32602, '$e');
        }
      }
    }
    return <String, Object?>{
      'description': p.description,
      'messages': <Object?>[
        <String, Object?>{
          'role': 'user',
          'content': <String, Object?>{'type': 'text', 'text': p.text(a)},
        },
      ],
    };
  }

  List<String> complete(String prompt, String arg, String value) {
    if (!_prompts.any((_Prompt p) => p.name == prompt)) {
      throw McpError(-32602, 'Unknown prompt: $prompt');
    }
    return arg == 'preset' || arg == 'a' || arg == 'b'
        ? _presetNames(value)
        : const <String>[];
  }
}

/// The backups in [dir] (the app's folder), read-only.
class BackupResources {
  const BackupResources(this.dir);
  final String dir;

  static const String scheme = 'pocketamp';
  static const String _backupTemplate = 'pocketamp://backup/{name}';
  static const String _presetTemplate = 'pocketamp://preset/{name}/{preset}';

  List<File> _files() {
    final Directory d = Directory(dir);
    if (!d.existsSync()) {
      return <File>[];
    }
    final List<File> files = d
        .listSync()
        .whereType<File>()
        .where((File f) => f.path.toLowerCase().endsWith('.json'))
        .toList();
    files.sort(
      (File a, File b) =>
          b.statSync().modified.compareTo(a.statSync().modified),
    );
    return files;
  }

  String _nameOf(File f) => f.uri.pathSegments.last;

  List<Map<String, Object?>> list() => <Map<String, Object?>>[
    for (final File f in _files())
      <String, Object?>{
        'uri': '$scheme://backup/${Uri.encodeComponent(_nameOf(f))}',
        'name': _nameOf(f),
        'description': 'A backup of the pedal\'s presets',
        'mimeType': 'application/json',
        'size': f.lengthSync(),
      },
  ];

  List<Map<String, Object?>> templates() => <Map<String, Object?>>[
    <String, Object?>{
      'uriTemplate': _backupTemplate,
      'name': 'backup',
      'description': 'A whole backup file from the app\'s backup folder',
      'mimeType': 'application/json',
    },
    <String, Object?>{
      'uriTemplate': _presetTemplate,
      'name': 'preset',
      'description': 'One preset (P01 to P80) of a backup file',
      'mimeType': 'application/json',
    },
  ];

  File _file(String uri, String name) {
    // Only a plain file name inside the folder: never a path.
    final String n = Uri.decodeComponent(name);
    if (n.isEmpty ||
        n.contains('/') ||
        n.contains('\\') ||
        n.startsWith('.') ||
        !n.toLowerCase().endsWith('.json')) {
      throw McpError(-32002, 'Resource not found', <String, Object?>{
        'uri': uri,
      });
    }
    final File f = File('$dir${Platform.pathSeparator}$n');
    if (!f.existsSync()) {
      throw McpError(-32002, 'Resource not found', <String, Object?>{
        'uri': uri,
      });
    }
    return f;
  }

  Map<String, Object?> read(String uri) {
    final Uri u;
    try {
      u = Uri.parse(uri);
    } on FormatException {
      throw McpError(-32602, 'Invalid uri: $uri');
    }
    final List<String> seg = u.pathSegments;
    if (u.scheme != scheme) {
      throw McpError(-32002, 'Resource not found', <String, Object?>{
        'uri': uri,
      });
    }
    final String text;
    if (u.host == 'backup' && seg.length == 1) {
      text = _file(uri, seg[0]).readAsStringSync();
    } else if (u.host == 'preset' && seg.length == 2) {
      final File f = _file(uri, seg[0]);
      final int id;
      try {
        id = parsePresetId(Uri.decodeComponent(seg[1]));
      } on Object {
        throw McpError(-32602, 'Not a preset: ${seg[1]}; use P01 to P80');
      }
      try {
        text = jsonEncode(<String, Object?>{
          'preset': _slot(id),
          ...PresetBackup.fromJson(f.readAsStringSync()).presetFields(id),
        });
      } on FormatException catch (e) {
        throw McpError(
          -32603,
          '${seg[0]} is not a preset backup: ${e.message}',
        );
      }
    } else {
      throw McpError(-32002, 'Resource not found', <String, Object?>{
        'uri': uri,
      });
    }
    return <String, Object?>{
      'contents': <Object?>[
        <String, Object?>{
          'uri': uri,
          'mimeType': 'application/json',
          'text': text,
        },
      ],
    };
  }

  List<String> complete(String template, String arg, String value) {
    if (template != _backupTemplate && template != _presetTemplate) {
      throw McpError(-32602, 'Unknown resource template: $template');
    }
    if (arg == 'name') {
      return <String>[
        for (final File f in _files())
          if (_nameOf(f).toLowerCase().startsWith(value.toLowerCase()))
            Uri.encodeComponent(_nameOf(f)),
      ];
    }
    return arg == 'preset' ? _presetNames(value) : const <String>[];
  }
}
