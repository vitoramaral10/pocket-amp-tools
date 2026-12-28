// SPDX-License-Identifier: GPL-3.0-only

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../presets/mefcs.dart';
import '../presets/preset_backup.dart';
import '../presets/preset_meta.dart';
import '../presets/setlist.dart';
import 'presets_page.dart';

/// Creates, renames, fills, orders and removes setlists. Every change is
/// kept at once (and syncs), like the preset details.
Future<void> showSetlistEditor(BuildContext context, PresetWorkspace w) =>
    showDialog<void>(
      context: context,
      builder: (BuildContext context) => _SetlistEditor(workspace: w),
    );

class _SetlistEditor extends StatefulWidget {
  const _SetlistEditor({required this.workspace});
  final PresetWorkspace workspace;

  @override
  State<_SetlistEditor> createState() => _SetlistEditorState();
}

class _SetlistEditorState extends State<_SetlistEditor> {
  int? _open;
  final TextEditingController _slot = TextEditingController();

  PresetDetails get _details => widget.workspace.details;
  List<Setlist> get _lists => _details.setlists;
  Setlist? get _current =>
      _open != null && _open! < _lists.length ? _lists[_open!] : null;

  @override
  void initState() {
    super.initState();
    _open = _lists.isEmpty ? null : (widget.workspace.liveSetlist ?? 0);
  }

  @override
  void dispose() {
    _slot.dispose();
    super.dispose();
  }

  void _changed() {
    _details.changed();
    // The Live section follows what was edited.
    widget.workspace.edited();
    setState(() {});
  }

  void _create() {
    if (_lists.length >= maxSetlists) {
      return;
    }
    _lists.add(Setlist(context.l10n.setlistDefaultName(n: _lists.length + 1)));
    _open = _lists.length - 1;
    _changed();
  }

  void _remove() {
    final int i = _open!;
    _lists.removeAt(i);
    final PresetWorkspace w = widget.workspace;
    if (w.liveSetlist == i) {
      w.playSetlist(null);
    } else if (w.liveSetlist != null && w.liveSetlist! > i) {
      w.liveSetlist = w.liveSetlist! - 1;
    }
    _open = _lists.isEmpty ? null : (i > 0 ? i - 1 : 0);
    _changed();
  }

  void _add(int slot) {
    final Setlist? l = _current;
    if (l != null && l.entries.length < maxSetlistEntries) {
      l.entries.add(SetlistEntry(slot));
      _slot.clear();
      _changed();
    }
  }

  String _label(int slot) {
    final PresetWorkspace w = widget.workspace;
    final PresetBackup? d = w.draft;
    final String name = w.details.metas[slot].name;
    if (name.isNotEmpty) {
      return name;
    }
    return d == null || slot >= d.usableCount
        ? ''
        : w.modelLabel('AMP', d.model(slot, 1));
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Setlist? l = _current;
    final int count = widget.workspace.draft?.usableCount ?? presetCount;
    final int? typed = parseSlot(_slot.text, count);
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                context.l10n.setlistsTitle,
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: 12),
              Flexible(
                child: SingleChildScrollView(
                  child: _body(theme, l, count, typed),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(context.l10n.done),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body(ThemeData theme, Setlist? l, int count, int? typed) {
    return SizedBox(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: _lists.isEmpty
                    ? Text(context.l10n.noSetlistsYet)
                    : DropdownButton<int>(
                        isExpanded: true,
                        value: _open,
                        items: <DropdownMenuItem<int>>[
                          for (final (int i, Setlist s) in _lists.indexed)
                            DropdownMenuItem<int>(
                              value: i,
                              child: Text(
                                s.name,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                        onChanged: (int? v) => setState(() => _open = v),
                      ),
              ),
              IconButton(
                tooltip: context.l10n.newSetlist,
                onPressed: _lists.length < maxSetlists ? _create : null,
                icon: const Icon(Icons.add),
              ),
              IconButton(
                tooltip: context.l10n.removeSetlist,
                onPressed: l == null ? null : _remove,
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ),
          if (l != null) ...<Widget>[
            TextFormField(
              key: ObjectKey(l),
              initialValue: l.name,
              maxLength: maxSetlistName,
              decoration: InputDecoration(labelText: context.l10n.nameLabel),
              onChanged: (String v) {
                if (v.trim().isNotEmpty) {
                  l.name = v.trim();
                  _details.changed();
                }
              },
            ),
            const SizedBox(height: 8),
            if (l.entries.isEmpty)
              Text(
                context.l10n.addPresetsHint,
                style: theme.textTheme.bodySmall,
              ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 320),
              child: ReorderableListView(
                shrinkWrap: true,
                buildDefaultDragHandles: true,
                onReorderItem: (int from, int to) {
                  l.entries.insert(to, l.entries.removeAt(from));
                  _changed();
                },
                children: <Widget>[
                  for (final (int i, SetlistEntry e) in l.entries.indexed)
                    ListTile(
                      key: ObjectKey(e),
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        '${i + 1}.  ${slotName(e.slot)}  ${_label(e.slot)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: TextFormField(
                        initialValue: e.note,
                        maxLength: maxSetlistNote,
                        decoration: InputDecoration(
                          hintText: context.l10n.noteHint,
                          counterText: '',
                        ),
                        onChanged: (String v) {
                          e.note = v;
                          _details.changed();
                        },
                      ),
                      trailing: Padding(
                        padding: const EdgeInsets.only(right: 32),
                        child: IconButton(
                          tooltip: context.l10n.removeFromSetlist,
                          onPressed: () {
                            l.entries.remove(e);
                            _changed();
                          },
                          icon: const Icon(Icons.close),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: _slot,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                    onSubmitted: (_) => typed == null ? null : _add(typed),
                    decoration: InputDecoration(
                      labelText: context.l10n.presetNumber,
                      hintText: context.l10n.rangeHint(count: count),
                      errorText: _slot.text.trim().isEmpty || typed != null
                          ? null
                          : context.l10n.rangeError(count: count),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: typed == null ? null : () => _add(typed),
                  child: Text(context.l10n.add),
                ),
              ],
            ),
            TextButton(
              onPressed: widget.workspace.draft == null
                  ? null
                  : () => _add(widget.workspace.selected),
              child: Text(
                context.l10n.addOpenPreset(
                  slot: slotName(widget.workspace.selected),
                ),
              ),
            ),
            Text(
              context.l10n.setlistPointsToSlot,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}
