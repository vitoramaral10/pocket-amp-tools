// SPDX-License-Identifier: GPL-3.0-only
//
// Finding the pedal on the MIDI ports with the identity query, and the link
// that query and the update share. Free of Flutter, so the command line and
// the MCP server use it too.

import 'dart:async';
import 'dart:collection';
import 'dart:typed_data';

import 'firmware_package.dart';
import 'midi/midi_backend.dart';
import 'ota_protocol.dart';
import 'presets/preset_backup.dart';
import 'presets/preset_session.dart';

/// USB ids seen on Pocket AMP units: firmware up to V1.03, V1.05, and the
/// update loader.
const Set<String> knownUsbIds = <String>{'4c4a:c755', '3654:7756', '4d4a:4155'};
const List<String> portNameHints = <String>[
  'pocket amp',
  'usb composite device',
  'jieli',
];

/// Timing knobs; the defaults match the tool that was validated on hardware.
class UpdateTimings {
  const UpdateTimings({
    this.identityTimeout = const Duration(milliseconds: 750),
    this.loaderIdle = const Duration(seconds: 10),
    this.flashIdle = const Duration(seconds: 180),
    this.minPhaseTotal = const Duration(seconds: 120),
    this.afterSuccess = const Duration(milliseconds: 600),
    this.waitLoader = const Duration(seconds: 40),
    this.waitReboot = const Duration(seconds: 60),
    this.rescanEvery = const Duration(milliseconds: 600),
  });

  final Duration identityTimeout;
  final Duration loaderIdle;
  final Duration flashIdle;
  final Duration minPhaseTotal;
  final Duration afterSuccess;
  final Duration waitLoader;
  final Duration waitReboot;
  final Duration rescanEvery;
}

/// A pedal that answered the identity query.
class DetectedPedal {
  const DetectedPedal(this.port, this.identity, {this.presetsOnly = false});
  final MidiPortRef port;

  /// A name not on the confirmed list whose preset area is laid out like a
  /// Pocket AMP's: its presets can be used, its firmware is never updated.
  /// An FM-1 answers the same identity query on the same chip.
  final bool presetsOnly;

  /// e.g. `Pocket AMP_105`, or `ota-Pocket AMP_103` while in the loader.
  final String identity;

  bool get inLoader => identity.startsWith('ota-');
  String get family => familyOf(identity);

  /// `PIXIE1` when this is another brand's unit of [family], else null.
  String? get rebrand => rebrandOf(identity);
  String get version => versionOf(identity);
}

/// Frames in, frames out, on one open port.
class OtaLink {
  OtaLink(this._conn) {
    _sub = _conn.messages.listen(
      (Uint8List m) {
        trace?.call('rx ${_hex(m)}');
        final OtaMessage? msg = parseFrame(m);
        if (msg != null) {
          _queue.add(msg);
          _wake();
        }
      },
      onError: (Object e) {
        _gone = e is MidiPortGone ? e : MidiPortGone('$e');
        _wake();
      },
      onDone: () {
        _gone ??= const MidiPortGone('(closed)');
        _wake();
      },
    );
  }

  /// Raw traffic tap for diagnosing a device on the bench.
  static void Function(String line)? trace;

  static String _hex(List<int> b) {
    final String h = b
        .take(24)
        .map((int x) => x.toRadixString(16).padLeft(2, '0'))
        .join(' ');
    return b.length > 24 ? '$h … (${b.length} bytes)' : h;
  }

  final MidiConnection _conn;
  late final StreamSubscription<Uint8List> _sub;
  final Queue<OtaMessage> _queue = Queue<OtaMessage>();
  MidiPortGone? _gone;
  Completer<void>? _waiter;

  void _wake() {
    final Completer<void>? w = _waiter;
    _waiter = null;
    if (w != null && !w.isCompleted) {
      w.complete();
    }
  }

  /// Next frame, or null on timeout. Throws [MidiPortGone] once the port is
  /// gone and nothing is left in the queue.
  Future<OtaMessage?> read(Duration timeout) async {
    final Stopwatch clock = Stopwatch()..start();
    while (_queue.isEmpty) {
      if (_gone != null) {
        throw _gone!;
      }
      final Duration left = timeout - clock.elapsed;
      if (left <= Duration.zero) {
        return null;
      }
      final Completer<void> w = Completer<void>();
      _waiter = w;
      await w.future.timeout(left, onTimeout: () {});
    }
    return _queue.removeFirst();
  }

  Future<void> send(Uint8List sysex) {
    trace?.call('tx ${_hex(sysex)}');
    return _conn.send(sysex);
  }

  Future<Uint8List?> query(int command, Duration timeout) async {
    _queue.clear();
    await send(buildFrame(command));
    final Stopwatch clock = Stopwatch()..start();
    while (clock.elapsed < timeout) {
      final OtaMessage? m = await read(timeout - clock.elapsed);
      if (m != null && m.command == command) {
        return m.payload;
      }
    }
    return null;
  }

  Future<String?> identity(Duration timeout) async {
    for (int i = 0; i < 2; i++) {
      final Uint8List? reply = await query(cmdIdentity, timeout);
      if (reply != null) {
        return asciiZ(reply);
      }
    }
    return null;
  }

  Future<void> close() async {
    await _sub.cancel();
    try {
      await _conn.close();
    } catch (_) {
      // Closing a port whose device vanished is allowed to fail.
    }
  }
}

/// Looks for a supported pedal; [PedalUpdater] adds the update on top.
class PedalDetector {
  PedalDetector(
    this.backend, {
    this.timings = const UpdateTimings(),
    void Function(String line)? log,
  }) : log = log ?? ((String _) {});

  final MidiBackend backend;
  final UpdateTimings timings;
  final void Function(String line) log;

  static bool looksLikePedal(MidiPortRef p) {
    if (p.usbId != null && knownUsbIds.contains(p.usbId)) {
      return true;
    }
    final String n = p.name.toLowerCase();
    return portNameHints.any(n.contains);
  }

  /// Ports in the order they should be probed: likely pedals first. With
  /// [known], other ports are only probed if their name is not in it, i.e.
  /// they appeared after [known] was taken.
  Future<List<MidiPortRef>> candidates([Set<String>? known]) async {
    // Bluetooth ports never get update traffic, not even the identity query.
    final List<MidiPortRef> ports = <MidiPortRef>[
      for (final MidiPortRef p in await backend.listPorts())
        if (!p.bluetooth) p,
    ];
    return <MidiPortRef>[
      ...ports.where(looksLikePedal),
      ...ports.where(
        (MidiPortRef p) =>
            !looksLikePedal(p) && (known == null || !known.contains(p.name)),
      ),
    ];
  }

  /// Opens [port] and asks for its identity. Returns the open link when
  /// [accept] likes the answer; closes it otherwise, also when the port fails
  /// with an I/O error while being asked.
  Future<(OtaLink, String)?> probe(
    MidiPortRef port,
    bool Function(String identity) accept,
  ) async {
    final OtaLink link;
    try {
      link = OtaLink(await backend.open(port));
    } catch (e) {
      log('  ${port.name}: cannot open ($e)');
      return null;
    }
    try {
      final String? id = await link.identity(timings.identityTimeout);
      if (id != null && accept(id)) {
        return (link, id);
      }
      if (id != null) {
        log('  ${port.name}: answered "$id", not a supported pedal');
      }
    } on MidiPortGone {
      // Fall through and close.
    } on MidiIoException catch (e) {
      log('  ${port.name}: I/O error ($e)');
    }
    await link.close();
    return null;
  }

  static bool isSupported(String id) =>
      supportedProducts.contains(familyOf(id));

  /// Looks for a supported pedal on every MIDI port. Only the identity query
  /// is sent, and preset reads to a device that answered it with a name not
  /// on the list.
  Future<DetectedPedal?> detect() async {
    final List<MidiPortRef> ports = await candidates();
    log('Ports: ${ports.isEmpty ? '(none)' : ports.join(', ')}');
    final List<(MidiPortRef, String)> unlisted = <(MidiPortRef, String)>[];
    for (final MidiPortRef p in ports) {
      final (OtaLink, String)? hit = await probe(p, (String id) {
        if (isSupported(id)) {
          return true;
        }
        // In the loader there are no presets to look at.
        if (!id.startsWith('ota-')) {
          unlisted.add((p, id));
        }
        return false;
      });
      if (hit != null) {
        await hit.$1.close();
        log('Found "${hit.$2}" on ${p.name}');
        return DetectedPedal(p, hit.$2);
      }
    }
    for (final (MidiPortRef p, String id) in unlisted) {
      if (await _hasPocketAmpPresets(p)) {
        log('Found "$id" on ${p.name}, presets only');
        return DetectedPedal(p, id, presetsOnly: true);
      }
    }
    return _detectBluetooth();
  }

  /// Whether the preset area on [port] reads like a Pocket AMP's, in the
  /// V1.05 layout or the older one without an EQ table. Reads only.
  Future<bool> _hasPocketAmpPresets(MidiPortRef port) async {
    try {
      final PresetSession s = PresetSession(await backend.open(port));
      try {
        await readPresetBank(s, '');
        return true;
      } on UnknownPresetLayout catch (e) {
        return isOldPresetArea(e.area);
      } finally {
        await s.close();
      }
    } catch (e) {
      log('  ${port.name}: presets not readable ($e)');
      return false;
    }
  }

  /// A Pocket AMP over Bluetooth, confirmed by reading its active preset.
  /// The radio does not tell the firmware version.
  Future<DetectedPedal?> _detectBluetooth() async {
    for (final MidiPortRef p in await backend.listPorts()) {
      if (!p.bluetooth) {
        continue;
      }
      try {
        final PresetSession s = PresetSession(await backend.open(p));
        try {
          await s.readLive();
        } finally {
          await s.close();
        }
        final String id = isSupported(p.name) ? p.name : 'Pocket AMP_BLE';
        log('Found "$id" over Bluetooth');
        return DetectedPedal(p, id);
      } catch (e) {
        log('  ${p.name} (Bluetooth): $e');
      }
    }
    return null;
  }
}
