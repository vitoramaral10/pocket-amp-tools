// SPDX-License-Identifier: GPL-3.0-only

import 'dart:typed_data';

import 'mefcs.dart';
import 'preset_backup.dart';
import 'preset_meta.dart';

/// What to do with a preset and another slot (ADR 0001).
enum ArrangeOp {
  /// The source stays; the target takes its place.
  copy,

  /// The two exchange places.
  swap,

  /// The source goes to the target slot and the presets in between shift by
  /// one, so no preset is lost.
  move,
}

/// Whether the EQ record of [id] is one Save EQ can write back.
bool eqWritable(PresetBackup d, int id) {
  try {
    saveEqPacket(id, d.eqRecord(id));
    return true;
  } on ArgumentError {
    return false;
  }
}

/// What [arrange] did.
class Arranged {
  const Arranged({required this.slots, required this.eqCarried});

  /// The slots whose preset changed.
  final List<int> slots;

  /// False when an EQ record the app cannot write back was involved: every
  /// EQ stayed where it was, as stored.
  final bool eqCarried;
}

/// Applies [op] with [from] and [to] to the presets of [d] and, with
/// [details], to the names, labels and ratings in [metas]. Swap and move
/// always carry the details with the preset; for a copy they replace the
/// target's only when [details] is set.
///
/// Only the draft changes: nothing reaches the pedal until it is written,
/// and the write guard sees the result as any other edit. Presets are moved
/// as stored (no round trip through the named fields), so a preset keeps
/// every byte. The EQ travels with the preset only when every slot involved
/// has one the pedal takes; otherwise all EQ records stay, as with the
/// assistant's copy.
Arranged arrange(
  PresetBackup d,
  List<PresetMeta> metas,
  ArrangeOp op,
  int from,
  int to, {
  bool details = true,
}) {
  final int n = d.usableCount;
  if (d.oldLayout) {
    throw StateError('Presets from older clone firmware are view only.');
  }
  if (from < 0 || from >= n || to < 0 || to >= n) {
    throw RangeError('Presets are P01 to P$n.');
  }
  if (from == to) {
    return const Arranged(slots: <int>[], eqCarried: true);
  }
  // source[i]: the slot whose preset ends up in slot i.
  final List<int> source = List<int>.generate(n, (int i) => i);
  switch (op) {
    case ArrangeOp.copy:
      source[to] = from;
    case ArrangeOp.swap:
      source[to] = from;
      source[from] = to;
    case ArrangeOp.move:
      final List<int> order = List<int>.generate(n, (int i) => i)
        ..removeAt(from)
        ..insert(to, from);
      source.setAll(0, order);
  }
  final List<int> slots = <int>[
    for (int i = 0; i < n; i++)
      if (source[i] != i) i,
  ];
  final bool eqCarried = <int>{
    ...slots,
    for (final int i in slots) source[i],
  }.every((int i) => eqWritable(d, i));

  final List<Uint8List> presets = <Uint8List>[
    for (int i = 0; i < n; i++) Uint8List.fromList(d.preset(i)),
  ];
  final List<Uint8List> eqs = <Uint8List>[
    for (int i = 0; i < n; i++) Uint8List.fromList(d.eqRecord(i)),
  ];
  final List<PresetMeta> was = <PresetMeta>[
    for (int i = 0; i < n; i++) PresetMeta.fromJson(metas[i].toJson()),
  ];
  for (final int i in slots) {
    d.presets.setAll(i * presetSize, presets[source[i]]);
    if (eqCarried) {
      d.eq.setAll(eqHeaderLength + i * eqRecordLength, eqs[source[i]]);
    }
    if (op != ArrangeOp.copy || details) {
      metas[i] = was[source[i]];
    }
  }
  return Arranged(slots: slots, eqCarried: eqCarried);
}
