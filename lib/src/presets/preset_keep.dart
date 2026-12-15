// SPDX-License-Identifier: GPL-3.0-only

import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';

import 'preset_backup.dart';
import 'preset_session.dart';

/// The copies the app keeps of the pedal's presets before it changes them.
/// Apart from [PresetService] so the command line, which has no Flutter
/// plugins, does not pull in `path_provider`.
class KeptBackups {
  /// Keeps a copy in `Documents/Pocket AMP Tools`, so a backup taken right
  /// before an update survives the app being closed.
  static Future<File> keepCopy(PresetBackup backup) async {
    final String text = backup.toJson();
    // A backup that cannot be opened again is no backup.
    final PresetBackup back = PresetBackup.fromJson(text);
    if (PresetDiff.between(back, backup).isEmpty == false) {
      throw const PresetIoException(
        'The backup file would not restore the same presets.',
      );
    }
    final File f = await _inKeepDir(backup.suggestedFileName);
    await f.writeAsString(text);
    return f;
  }

  /// Keeps the raw preset area of a pedal whose layout is unknown, so the
  /// bytes are not lost and can be studied later.
  static Future<File> keepRaw(String identity, Uint8List area) async {
    final String stamp = DateTime.now()
        .toIso8601String()
        .split('.')
        .first
        .replaceAll(':', '');
    // The identity comes from the device: keep only safe characters.
    final String name = identity.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
    final File f = await _inKeepDir('raw-$name-$stamp.bin');
    await f.writeAsBytes(area);
    return f;
  }

  /// Backups and raw copies kept in `Documents/Pocket AMP Tools`, by name,
  /// newest first. Files that do not read as a backup are listed with their
  /// error; a raw copy that can be restored has neither.
  static Future<List<(File, PresetBackup?, String?)>> kept() async {
    final Directory dir = (await _inKeepDir('x')).parent;
    // Backups made while the app was called Pocket AMP Upgrader stay where
    // they were and are listed too.
    final Directory old = Directory(
      '${dir.parent.path}${Platform.pathSeparator}Pocket AMP Upgrader',
    );
    // One unreadable folder or a file that goes away while listing leaves
    // the rest of the list.
    bool usable(File f) {
      try {
        return (f.path.endsWith('.json') ||
                rawIdentity(f.uri.pathSegments.last) != null) &&
            // Regular files only (no links, pipes or devices), and small: a
            // backup is about 100 KB.
            FileSystemEntity.typeSync(f.path, followLinks: false) ==
                FileSystemEntityType.file &&
            f.lengthSync() < 4 << 20;
      } on FileSystemException {
        return false;
      }
    }

    final List<File> files =
        <File>[
          for (final Directory d in <Directory>[dir, old])
            if (d.existsSync())
              ...() {
                try {
                  return d.listSync().whereType<File>().where(usable);
                } on FileSystemException {
                  return const <File>[];
                }
              }(),
        ]..sort(
          (File a, File b) =>
              b.uri.pathSegments.last.compareTo(a.uri.pathSegments.last),
        );
    return <(File, PresetBackup?, String?)>[
      for (final File f in files) await _read(f),
    ];
  }

  /// The pedal identity in the name [keepRaw] gives a raw copy, or null.
  static String? rawIdentity(String name) {
    final String? id = RegExp(r'^raw-(.+)-\d{4}-\d{2}-\d{2}T\d{6}\.bin$')
        .firstMatch(name)
        ?.group(1);
    final int cut = id?.lastIndexOf('_') ?? -1;
    // keepRaw wrote spaces as '_' (`DONNER Pocket AMP_008`); the last '_'
    // still splits the family from the version.
    return cut < 0
        ? id
        : '${id!.substring(0, cut).replaceAll('_', ' ')}${id.substring(cut)}';
  }

  /// A raw copy reads as no backup and no error when its P01..P79 can be
  /// restored (see [restoreOld]).
  static Future<(File, PresetBackup?, String?)> _read(File f) async {
    try {
      if (await f.length() > 4 << 20) {
        throw const FormatException('too large for a backup');
      }
      if (f.path.endsWith('.bin')) {
        return isOldPresetArea(await f.readAsBytes())
            ? (f, null, null)
            : (f, null, 'raw copy in a layout the app does not know');
      }
      return (f, PresetBackup.fromJson(await f.readAsString()), null);
    } catch (e) {
      return (f, null, '$e');
    }
  }

  static Future<File> _inKeepDir(String name) async {
    final Directory docs = await getApplicationDocumentsDirectory();
    final Directory dir = Directory(
      '${docs.path}${Platform.pathSeparator}Pocket AMP Tools',
    );
    await dir.create(recursive: true);
    return File('${dir.path}${Platform.pathSeparator}$name');
  }
}
