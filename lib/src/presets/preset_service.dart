// SPDX-License-Identifier: GPL-3.0-only

import 'dart:typed_data';

import '../firmware_package.dart';
import '../midi/midi_backend.dart';
import '../pedal_detect.dart';
import 'amp_upload.dart';
import 'ir_upload.dart';
import 'live_link.dart';
import 'preset_backup.dart';
import 'preset_session.dart';

/// Backs up and restores the preset bank of a detected pedal.
class PresetService {
  PresetService(this.backend);

  final MidiBackend backend;

  Future<PresetBackup> backup(
    DetectedPedal pedal, {
    void Function(double fraction)? onProgress,
  }) async {
    _checkPedal(pedal);
    final PresetSession s = PresetSession(await _open(pedal));
    try {
      return await readPresetBank(s, pedal.identity, onProgress: onProgress);
    } finally {
      await s.close();
    }
  }

  Future<PresetDiff> restore(
    DetectedPedal pedal,
    PresetBackup backup, {
    void Function(String step, double fraction)? onProgress,
    PresetBackup? expected,
  }) async {
    _checkPedal(pedal);
    if (familyOf(backup.identity) != pedal.family) {
      throw PresetIoException(
        'This backup is from a "${familyOf(backup.identity)}", '
        'not a "${pedal.family}".',
      );
    }
    final PresetSession s = PresetSession(await _open(pedal));
    try {
      return await restorePresetBank(
        s,
        backup,
        onProgress: onProgress,
        expected: expected,
        rawFlash: pedal.port.bluetooth,
      );
    } finally {
      await s.close();
    }
  }

  /// Restores P01..P79 from the raw copy [area] of [identity], a pedal on
  /// older clone firmware; P80 and the EQ stay as the pedal has them. Returns
  /// what was restored and the bank as written.
  Future<(PresetDiff, PresetBackup)> restoreOld(
    DetectedPedal pedal,
    String identity,
    Uint8List area, {
    void Function(String step, double fraction)? onProgress,
  }) async {
    _checkPedal(pedal);
    if (familyOf(identity) != pedal.family) {
      throw PresetIoException(
        'This raw copy is from a "${familyOf(identity)}", '
        'not a "${pedal.family}".',
      );
    }
    final PresetSession s = PresetSession(await _open(pedal));
    try {
      final PresetBackup now = await readPresetBank(
        s,
        pedal.identity,
        onProgress: (double f) => onProgress?.call('Reading the pedal', f),
      );
      final PresetBackup b = now.withOldPresets(area);
      return (
        await restorePresetBank(
          s,
          b,
          onProgress: onProgress,
          expected: now,
          rawFlash: pedal.port.bluetooth,
        ),
        b,
      );
    } on FormatException catch (e) {
      throw PresetIoException(e.message);
    } finally {
      await s.close();
    }
  }

  /// Opens the pedal for live editing. Close the link before any other
  /// operation: only one can use the port at a time.
  Future<LiveLink> openLive(
    DetectedPedal pedal, {
    required void Function(Object error) onError,
  }) async {
    _checkPedal(pedal);
    return LiveLink(PresetSession(await _open(pedal)), onError: onError);
  }

  /// AMP and CAB model names stored on the pedal, as stored.
  Future<(List<String>, List<String>)> readNames(DetectedPedal pedal) async {
    _checkPedal(pedal);
    final PresetSession s = PresetSession(await _open(pedal));
    try {
      return (await s.readNames(amp: true), await s.readNames(amp: false));
    } finally {
      await s.close();
    }
  }

  /// Puts [pcm] in CAB slot [slot] (0..19) named [name] and returns the CAB
  /// names read back afterwards.
  Future<List<String>> uploadIr(
    DetectedPedal pedal,
    int slot,
    String name,
    Uint8List pcm, {
    void Function(double fraction)? onProgress,
  }) => _upload(
    pedal,
    irUploadPackets(slot, name, pcm),
    amp: false,
    slot: slot,
    want: sanitizeIrName(name),
    what: 'IR',
    onProgress: onProgress,
  );

  /// Puts a "NAM\0" network [image] in AMP slot [slot] (0..19) and returns
  /// the AMP names read back afterwards.
  Future<List<String>> uploadAmp(
    DetectedPedal pedal,
    int slot,
    Uint8List image, {
    void Function(double fraction)? onProgress,
  }) => _upload(
    pedal,
    ampUploadPackets(slot, image),
    amp: true,
    slot: slot,
    want: namImageName(image),
    what: 'network',
    onProgress: onProgress,
  );

  Future<List<String>> _upload(
    DetectedPedal pedal,
    List<(Uint8List, String)> packets, {
    required bool amp,
    required int slot,
    required String want,
    required String what,
    void Function(double fraction)? onProgress,
  }) async {
    _checkPedal(pedal);
    final PresetSession s = PresetSession(await _open(pedal));
    try {
      for (final (int i, (Uint8List packet, String step)) in packets.indexed) {
        // The last packet copies the buffer to flash.
        await s.write(packet, step, once: i == packets.length - 1);
        onProgress?.call((i + 1) / packets.length);
      }
      final List<String> names = await s.readNames(amp: amp);
      final String got = names[slot];
      if (got != want) {
        throw PresetIoException(
          'The pedal answered, but slot ${slot + 1} reads "$got", not '
          '"$want". Send the $what again.',
        );
      }
      return names;
    } finally {
      await s.close();
    }
  }

  /// Opens the pedal's port after checking it is still the port that was
  /// detected: on some systems a port's id goes to another device when
  /// devices are plugged or unplugged.
  Future<MidiConnection> _open(DetectedPedal pedal) async {
    final bool there = (await backend.listPorts()).any(
      (MidiPortRef p) =>
          p.id == pedal.port.id &&
          p.name == pedal.port.name &&
          p.usbId == pedal.port.usbId,
    );
    if (!there) {
      throw const PresetIoException(
        'The pedal is no longer where it was detected. Click Detect again.',
      );
    }
    return backend.open(pedal.port);
  }

  static void _checkPedal(DetectedPedal pedal) {
    if (pedal.inLoader) {
      throw const PresetIoException(
        'The pedal is in update mode; presets can only be read after the '
        'update finishes.',
      );
    }
  }
}
