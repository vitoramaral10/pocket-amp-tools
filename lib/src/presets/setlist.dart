// SPDX-License-Identifier: GPL-3.0-only

import 'mefcs.dart';

const int maxSetlists = 50;
const int maxSetlistEntries = 200;
const int maxSetlistName = 80;
const int maxSetlistNote = 200;

/// One song of a setlist: the slot to play and what to remember about it.
/// The entry points to the slot, not to a sound: if the slot is rewritten,
/// it plays the new one.
class SetlistEntry {
  SetlistEntry(this.slot, [this.note = '']);

  int slot;
  String note;

  Map<String, Object> toJson() => <String, Object>{
    'slot': slot + 1,
    if (note.isNotEmpty) 'note': note,
  };
}

/// An ordered list of preset slots for a gig.
class Setlist {
  Setlist(this.name, [List<SetlistEntry>? entries])
    : entries = entries ?? <SetlistEntry>[];

  String name;
  final List<SetlistEntry> entries;

  Map<String, Object> toJson() => <String, Object>{
    'name': name,
    'entries': <Object>[for (final SetlistEntry e in entries) e.toJson()],
  };
}

/// The setlists in [j] (a list as [setlistsToJson] writes). With [strict]
/// anything out of shape throws [FormatException], for what another device
/// sends; otherwise bad entries are dropped, for the app's own file.
List<Setlist> parseSetlists(Object? j, {bool strict = false}) {
  Never bad(String why) => throw FormatException('setlists: $why');
  if (j is! List<Object?>) {
    if (strict) {
      bad('expected a list');
    }
    return <Setlist>[];
  }
  if (strict && j.length > maxSetlists) {
    bad('too many setlists');
  }
  final List<Setlist> out = <Setlist>[];
  for (final Object? s in j.take(maxSetlists)) {
    final Object? name = s is Map<String, Object?> ? s['name'] : null;
    final Object? entries = s is Map<String, Object?> ? s['entries'] : null;
    if (name is! String ||
        name.trim().isEmpty ||
        name.length > maxSetlistName ||
        entries is! List<Object?> ||
        entries.length > maxSetlistEntries) {
      if (strict) {
        bad('bad setlist');
      }
      continue;
    }
    final List<SetlistEntry> list = <SetlistEntry>[];
    for (final Object? e in entries) {
      final Object? slot = e is Map<String, Object?> ? e['slot'] : null;
      final Object? note = e is Map<String, Object?> ? e['note'] : null;
      if (slot is! int ||
          slot < 1 ||
          slot > presetCount ||
          (note != null && (note is! String || note.length > maxSetlistNote))) {
        if (strict) {
          bad('bad entry in "$name"');
        }
        continue;
      }
      list.add(SetlistEntry(slot - 1, (note as String?) ?? ''));
    }
    out.add(Setlist(name.trim(), list));
  }
  return out;
}

List<Object> setlistsToJson(List<Setlist> l) => <Object>[
  for (final Setlist s in l) s.toJson(),
];
