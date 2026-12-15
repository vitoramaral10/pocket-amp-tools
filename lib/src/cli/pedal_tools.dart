// SPDX-License-Identifier: GPL-3.0-only
//
// The pedal as tools, for the MCP server and the command line. Same safety
// model as the app: the bank is read and saved before anything is written,
// nothing is written unless it was switched on when the program started, and
// every packet still goes through the write guard in the preset session.

import 'dart:convert';
import 'dart:io';

import '../assistant/tool.dart';
import '../midi/midi_backend.dart';
import '../pedal_detect.dart';
import '../presets/mefcs.dart' show presetCount;
import '../presets/preset_backup.dart';
import '../presets/preset_service.dart';
import '../presets/preset_session.dart';

const Map<String, Object?> _fileArg = <String, Object?>{
  'type': 'string',
  'description':
      'A backup file (.json) to use instead of the pedal. Leave out to read '
      'the pedal.',
};

const Map<String, Object?> _presetArg = <String, Object?>{
  'type': 'string',
  'description': 'P01 to P80.',
};

/// 'P05', 'p5' or 5 to the index 4; throws [ToolError] outside P01..P80.
int parsePresetId(Object? v) {
  final String s = '$v'.trim().toUpperCase();
  final int? n = int.tryParse(s.startsWith('P') ? s.substring(1) : s);
  if (n == null || n < 1 || n > presetCount) {
    throw ToolError('"$v" is not a preset; use P01 to P$presetCount.');
  }
  return n - 1;
}

String _slot(int id) => 'P${(id + 1).toString().padLeft(2, '0')}';

const Map<String, Object?> _str = <String, Object?>{'type': 'string'};
const Map<String, Object?> _bool = <String, Object?>{'type': 'boolean'};

Map<String, Object?> _object(
  Map<String, Object?> props, {
  List<String> required = const <String>[],
}) => <String, Object?>{
  'type': 'object',
  'properties': props,
  'required': required,
};

final Map<String, Object?> _presetSchema = <String, Object?>{
  'type': 'object',
  'properties': <String, Object?>{'preset': _str},
  'required': <String>['preset'],
  'additionalProperties': true,
};

/// Where the app keeps its copies, so the ones taken here show up in its
/// Backups list.
String defaultBackupDir() {
  final Map<String, String> env = Platform.environment;
  final String home = env['USERPROFILE'] ?? env['HOME'] ?? '.';
  return '$home${Platform.pathSeparator}Documents'
      '${Platform.pathSeparator}Pocket AMP Tools';
}

/// The tools. [allowWrite] is decided by whoever starts the program, never
/// by the caller of a tool, so a model cannot switch it on by itself.
List<AssistantTool> pedalTools(
  MidiBackend backend, {
  bool allowWrite = false,
  String? backupDir,
  void Function(String line)? log,
}) {
  final String keepIn = backupDir ?? defaultBackupDir();
  final PresetService service = PresetService(backend);

  Future<DetectedPedal> find() async {
    final ToolContext ctx = ToolContext.current;
    ctx.progress(0, 'Looking for the pedal');
    final DetectedPedal? p = await PedalDetector(
      backend,
      log: (String line) {
        log?.call(line);
        ctx.log('info', line);
      },
    ).detect();
    ctx.checkCancelled();
    if (p == null) {
      throw const ToolError(
        'No Pocket AMP found. Check the USB cable (or Bluetooth pairing) and '
        'that no other program, such as the app, has the pedal open.',
      );
    }
    return p;
  }

  PresetBackup fromFile(String path) {
    try {
      return PresetBackup.fromJson(File(path).readAsStringSync());
    } on FileSystemException catch (e) {
      throw ToolError('Cannot read "$path": ${e.message}.');
    } on FormatException catch (e) {
      throw ToolError('"$path" is not a preset backup: ${e.message}');
    }
  }

  Future<PresetBackup> source(Map<String, Object?> a) async {
    final Object? file = a['file'];
    if (file is String && file.isNotEmpty) {
      return fromFile(file);
    }
    final DetectedPedal pedal = await find();
    return _readPedal(service, pedal, 0.05, 1);
  }

  File save(PresetBackup b, String path) {
    final File f = File(path);
    f.parent.createSync(recursive: true);
    f.writeAsStringSync(b.toJson());
    ToolContext.current.resourcesChanged();
    return f;
  }

  Map<String, Object?> summary(PresetBackup b, int id) {
    final Map<String, Object> f = b.presetFields(id);
    return <String, Object?>{'preset': _slot(id), ...f};
  }

  return <AssistantTool>[
    AssistantTool(
      name: 'detect',
      description:
          'Looks for a Pocket AMP on the USB and Bluetooth ports and says '
          'what it found. Changes nothing.',
      parameters: const <String, Object?>{
        'type': 'object',
        'properties': <String, Object?>{},
      },
      annotations: const ToolAnnotations(title: 'Detect', readOnly: true),
      taskSupport: 'optional',
      outputSchema: _object(
        <String, Object?>{
          'identity': _str,
          'family': _str,
          'version': _str,
          'port': _str,
          'bluetooth': _bool,
          'inUpdateMode': _bool,
          'soldAs': _str,
        },
        required: <String>[
          'identity',
          'family',
          'version',
          'port',
          'bluetooth',
          'inUpdateMode',
        ],
      ),
      run: (Map<String, Object?> a) async {
        final DetectedPedal p = await find();
        return <String, Object?>{
          'identity': p.identity,
          'family': p.family,
          'version': p.version,
          'port': p.port.toString(),
          'bluetooth': p.port.bluetooth,
          'inUpdateMode': p.inLoader,
          if (p.rebrand != null) 'soldAs': p.rebrand,
        };
      },
    ),
    AssistantTool(
      name: 'backup',
      description:
          'Reads all 80 presets and the EQ from the pedal and saves them to a '
          'file. Changes nothing on the pedal.',
      parameters: const <String, Object?>{
        'type': 'object',
        'properties': <String, Object?>{
          'file': <String, Object?>{
            'type': 'string',
            'description':
                'Where to save. Leave out for the app\'s backup folder.',
          },
        },
      },
      annotations: const ToolAnnotations(title: 'Back up', readOnly: true),
      taskSupport: 'optional',
      outputSchema: _object(
        <String, Object?>{'saved': _str, 'pedal': _str},
        required: <String>['saved', 'pedal'],
      ),
      describe: (Map<String, Object?> a) => 'Back up the pedal',
      run: (Map<String, Object?> a) async {
        final DetectedPedal pedal = await find();
        final PresetBackup b = await _readPedal(service, pedal, 0.05, 0.95);
        final Object? to = a['file'];
        final String path = to is String && to.isNotEmpty
            ? to
            : '$keepIn${Platform.pathSeparator}${b.suggestedFileName}';
        save(b, path);
        return <String, Object?>{'saved': path, 'pedal': b.identity};
      },
    ),
    AssistantTool(
      name: 'list_presets',
      description:
          'Lists the 80 presets with the model in each block and which '
          'blocks are on.',
      parameters: const <String, Object?>{
        'type': 'object',
        'properties': <String, Object?>{'file': _fileArg},
      },
      annotations: const ToolAnnotations(title: 'List presets', readOnly: true),
      taskSupport: 'optional',
      outputSchema: _object(
        <String, Object?>{
          'pedal': _str,
          'presets': <String, Object?>{'type': 'array', 'items': _presetSchema},
        },
        required: <String>['pedal', 'presets'],
      ),
      run: (Map<String, Object?> a) async {
        final PresetBackup b = await source(a);
        return <String, Object?>{
          'pedal': b.identity,
          'presets': <Object?>[
            for (int i = 0; i < b.usableCount; i++) summary(b, i),
          ],
        };
      },
    ),
    AssistantTool(
      name: 'get_preset',
      description: 'One preset in full: the chain, the models, the knobs, EQ.',
      parameters: const <String, Object?>{
        'type': 'object',
        'properties': <String, Object?>{'preset': _presetArg, 'file': _fileArg},
        'required': <String>['preset'],
      },
      annotations: const ToolAnnotations(title: 'Get preset', readOnly: true),
      taskSupport: 'optional',
      outputSchema: _presetSchema,
      describe: (Map<String, Object?> a) => 'Get ${a['preset']}',
      run: (Map<String, Object?> a) async =>
          summary(await source(a), parsePresetId(a['preset'])),
    ),
    AssistantTool(
      name: 'set_preset',
      description:
          'Changes one preset in a backup FILE and saves the result as a new '
          'file; it never touches the pedal. Give "fields" in the shape '
          'get_preset returns (leave out what stays). Send the result to the '
          'pedal with restore.',
      parameters: const <String, Object?>{
        'type': 'object',
        'properties': <String, Object?>{
          'file': <String, Object?>{
            'type': 'string',
            'description': 'The backup to start from.',
          },
          'preset': _presetArg,
          'fields': <String, Object?>{
            'type': 'object',
            'description': 'The fields of the preset to replace.',
          },
          'out': <String, Object?>{
            'type': 'string',
            'description':
                'Where to save. Default: next to the file, '
                'ending in .edited.json.',
          },
        },
        'required': <String>['file', 'preset', 'fields'],
      },
      annotations: const ToolAnnotations(title: 'Edit preset in file'),
      outputSchema: _object(
        <String, Object?>{'saved': _str, 'preset': _presetSchema, 'next': _str},
        required: <String>['saved', 'preset'],
      ),
      describe: (Map<String, Object?> a) => 'Edit ${a['preset']} in a file',
      run: (Map<String, Object?> a) async {
        final String path = '${a['file']}';
        final int id = parsePresetId(a['preset']);
        final Object? fields = a['fields'];
        if (fields is! Map<String, Object?>) {
          throw const ToolError('"fields" must be an object.');
        }
        final PresetBackup b = fromFile(path).copy();
        // Start from what is there, so a partial "fields" keeps the rest.
        final Map<String, Object?> merged = <String, Object?>{
          ...b.presetFields(id),
          ...fields,
        };
        try {
          b.setPresetFields(id, merged);
        } on FormatException catch (e) {
          throw ToolError(e.message);
        }
        final Object? out = a['out'];
        final String to = out is String && out.isNotEmpty
            ? out
            : path.replaceFirst(RegExp(r'(\.json)?$'), '.edited.json');
        save(b, to);
        return <String, Object?>{
          'saved': to,
          'preset': summary(b, id),
          'next': 'Nothing was sent to the pedal. restore sends it.',
        };
      },
    ),
    AssistantTool(
      name: 'restore',
      description:
          'Sends the presets of a backup file to the pedal. The pedal is read '
          'and saved to a file first, and only the presets that differ are '
          'written. Without write=true it only says what would change. '
          'Writing also needs the program to have been started with --write.',
      parameters: const <String, Object?>{
        'type': 'object',
        'properties': <String, Object?>{
          'file': <String, Object?>{
            'type': 'string',
            'description': 'The backup to send.',
          },
          'write': <String, Object?>{
            'type': 'boolean',
            'description': 'true to write to the pedal; false only previews.',
          },
        },
        'required': <String>['file'],
      },
      annotations: const ToolAnnotations(
        title: 'Restore to pedal',
        destructive: true,
      ),
      taskSupport: 'optional',
      outputSchema: _object(
        <String, Object?>{
          'written': _bool,
          'wouldChange': _str,
          'changed': _str,
          'previousPresetsSavedTo': _str,
        },
        required: <String>['written'],
      ),
      describe: (Map<String, Object?> a) =>
          a['write'] == true ? 'Write ${a['file']} to the pedal' : 'Preview',
      run: (Map<String, Object?> a) async {
        final PresetBackup want = fromFile('${a['file']}');
        final bool write = a['write'] == true;
        if (write && !allowWrite) {
          throw const ToolError(
            'Writing to the pedal is off. The person has to start the '
            'program with --write; ask them. Nothing was written.',
          );
        }
        final DetectedPedal pedal = await find();
        final PresetBackup have = await _readPedal(service, pedal, 0.05, 0.4);
        final PresetDiff diff = PresetDiff.between(want, have);
        ToolContext.current.checkCancelled();
        if (!write) {
          return <String, Object?>{
            'wouldChange': diff.toString(),
            'written': false,
          };
        }
        final String kept =
            '$keepIn${Platform.pathSeparator}${have.suggestedFileName}';
        save(have, kept);
        // From here on the call runs to its end: a cancel would leave the
        // pedal half written.
        final ToolContext ctx = ToolContext.current
          ..log('notice', 'Writing ${diff.presets.length} presets to the pedal')
          ..commit();
        final PresetDiff done = await service.restore(
          pedal,
          want,
          expected: have,
          onProgress: (String step, double f) =>
              ctx.progress(0.4 + 0.6 * f, step),
        );
        return <String, Object?>{
          'written': true,
          'changed': done.toString(),
          'previousPresetsSavedTo': kept,
        };
      },
    ),
  ];
}

Future<PresetBackup> _readPedal(
  PresetService s,
  DetectedPedal p,
  double from,
  double to,
) async {
  try {
    return await s.backup(
      p,
      onProgress: ToolContext.current.step(
        from,
        to,
        'Reading the pedal',
        cancellable: true,
      ),
    );
  } on PresetIoException catch (e) {
    throw ToolError(e.message);
  } on MidiIoException catch (e) {
    throw ToolError(e.message);
  }
}

/// A tool's answer as the text the caller reads.
String toolText(Object? result) =>
    const JsonEncoder.withIndent('  ').convert(result);
