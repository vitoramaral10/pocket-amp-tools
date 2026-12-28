// SPDX-License-Identifier: GPL-3.0-only

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../library/library.dart';
import '../presets/ir_upload.dart';
import 'tone3000_page.dart';
import 'visuals.dart';

/// The user's amp captures and IRs kept on the computer, next to the 20
/// pedal slots of the same kind, with a way to put a file in a slot.
class LibraryPage extends StatelessWidget {
  const LibraryPage({
    super.key,
    required this.kind,
    required this.onKind,
    required this.items,
    required this.links,
    required this.names,
    required this.canUsePedal,
    required this.busy,
    required this.task,
    required this.fraction,
    required this.message,
    required this.messageIsError,
    required this.onReadNames,
    required this.onImport,
    this.onBrowse,
    required this.onRename,
    required this.onDelete,
    required this.onSendItem,
    required this.onLoadSlot,
  });

  final LibraryKind kind;
  final ValueChanged<LibraryKind> onKind;

  /// Null until the library folder is read.
  final List<LibraryItem>? items;

  /// Slot -> library file name, for slots written from the library.
  final Map<int, String> links;

  /// As stored on the pedal; null until read.
  final List<String>? names;
  final bool canUsePedal;

  /// Connected over Bluetooth: names can be read, files go over USB only.
  final bool busy;
  final String? task;
  final double? fraction;
  final String? message;
  final bool messageIsError;
  final VoidCallback onReadNames;
  final VoidCallback onImport;

  /// Opens the TONE3000 lists; null in a build without TONE3000's key.
  final VoidCallback? onBrowse;
  final ValueChanged<LibraryItem> onRename;
  final ValueChanged<LibraryItem> onDelete;
  final ValueChanged<LibraryItem> onSendItem;
  final ValueChanged<int> onLoadSlot;

  bool get _canSend => canUsePedal && !busy;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool amp = kind == LibraryKind.amp;
    final Widget files = _filesPanel(context, theme, amp);
    final Widget slots = _slotsPanel(context, theme, amp);
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      children: <Widget>[
        Wrap(
          spacing: 16,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: WrapAlignment.spaceBetween,
          children: <Widget>[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  context.l10n.libraryTitle,
                  style: theme.textTheme.titleLarge,
                ),
                Text(
                  amp
                      ? context.l10n.libraryAmpHint
                      : context.l10n.libraryCabHint(samples: irSampleCount),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            SegmentedButton<LibraryKind>(
              segments: <ButtonSegment<LibraryKind>>[
                ButtonSegment<LibraryKind>(
                  value: LibraryKind.amp,
                  icon: const BlockIcon('AMP', size: 18),
                  label: Text(context.l10n.ampsTab),
                ),
                ButtonSegment<LibraryKind>(
                  value: LibraryKind.cab,
                  icon: const BlockIcon('CAB', size: 18),
                  label: Text(context.l10n.cabsTab),
                ),
              ],
              selected: <LibraryKind>{kind},
              onSelectionChanged: busy
                  ? null
                  : (Set<LibraryKind> s) => onKind(s.single),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (task != null) ...<Widget>[
          Text(task!),
          const SizedBox(height: 6),
          LinearProgressIndicator(value: fraction),
          const SizedBox(height: 12),
        ] else if (message != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              message!,
              style: messageIsError
                  ? TextStyle(color: theme.colorScheme.error)
                  : null,
            ),
          ),
        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints c) => c.maxWidth >= 900
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(child: files),
                    const SizedBox(width: 24),
                    Expanded(child: slots),
                  ],
                )
              : Column(
                  children: <Widget>[files, const SizedBox(height: 24), slots],
                ),
        ),
      ],
    );
  }

  Widget _heading(ThemeData theme, String title, Widget action) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      children: <Widget>[
        Expanded(child: Text(title, style: theme.textTheme.titleMedium)),
        action,
      ],
    ),
  );

  Widget _filesPanel(BuildContext context, ThemeData theme, bool amp) {
    final List<LibraryItem>? list = items;
    // On a phone the button would leave the file name a few letters.
    final bool compact = MediaQuery.sizeOf(context).width < 600;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _heading(
          theme,
          list == null || list.isEmpty
              ? context.l10n.yourFiles
              : context.l10n.yourFilesN(count: list.length),
          FilledButton.tonalIcon(
            onPressed: busy ? null : onImport,
            icon: const Icon(Icons.add),
            label: Text(
              amp ? context.l10n.addNamFiles : context.l10n.addWavFiles,
            ),
          ),
        ),
        if (onBrowse != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: busy ? null : onBrowse,
                icon: const Icon(Icons.cloud_download_outlined),
                label: Semantics(
                  label: amp
                      ? context.l10n.getCapturesFull
                      : context.l10n.getIrsFull,
                  excludeSemantics: true,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Flexible(
                        child: Text(
                          amp
                              ? context.l10n.getCapturesFrom
                              : context.l10n.getIrsFrom,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Tone3000Logo(height: 14),
                    ],
                  ),
                ),
              ),
            ),
          ),
        if (list == null)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (list.isEmpty)
          EmptyState(
            icon: Icons.library_music_outlined,
            title: amp ? context.l10n.noCapturesYet : context.l10n.noIrsYet,
            message: amp ? context.l10n.addNamHint : context.l10n.addWavHint,
          )
        else
          Card.outlined(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: <Widget>[
                for (final (int i, LibraryItem it) in list.indexed) ...<Widget>[
                  if (i > 0) const Divider(height: 1),
                  ListTile(
                    leading: IconBadge.block(amp ? 'AMP' : 'CAB'),
                    title: Text(it.name, overflow: TextOverflow.ellipsis),
                    subtitle: _usedIn(context, it),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        if (!compact)
                          TextButton(
                            onPressed: _canSend && names != null
                                ? () => onSendItem(it)
                                : null,
                            child: Text(context.l10n.sendToPedal),
                          ),
                        PopupMenuButton<void Function()>(
                          tooltip: context.l10n.more,
                          enabled: !busy,
                          onSelected: (void Function() f) => f(),
                          itemBuilder: (BuildContext context) =>
                              <PopupMenuEntry<void Function()>>[
                                if (compact)
                                  PopupMenuItem<void Function()>(
                                    enabled: _canSend && names != null,
                                    value: () => onSendItem(it),
                                    child: Text(context.l10n.sendToPedal),
                                  ),
                                PopupMenuItem<void Function()>(
                                  value: () => onRename(it),
                                  child: Text(context.l10n.renameMenu),
                                ),
                                PopupMenuItem<void Function()>(
                                  value: () => onDelete(it),
                                  child: Text(
                                    context.l10n.deleteFromLibraryMenu,
                                  ),
                                ),
                              ],
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }

  Widget? _usedIn(BuildContext context, LibraryItem it) {
    final List<int> slots = <int>[
      for (final MapEntry<int, String> e in links.entries)
        if (e.value == it.name) e.key + 1,
    ]..sort();
    return slots.isEmpty
        ? null
        : Text(
            slots.length > 1
                ? context.l10n.inSlots(slots: slots.join(', '))
                : context.l10n.inSlot(slots: slots.join(', ')),
          );
  }

  Widget _slotsPanel(BuildContext context, ThemeData theme, bool amp) {
    final List<String>? n = names;
    final String block = amp ? 'AMP' : 'CAB';
    final bool canLoad = _canSend && (items?.isNotEmpty ?? false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _heading(
          theme,
          context.l10n.onThePedal,
          OutlinedButton.icon(
            onPressed: canUsePedal && !busy ? onReadNames : null,
            icon: const Icon(Icons.refresh),
            label: Text(
              n == null
                  ? context.l10n.readFromPedal
                  : context.l10n.readAgainShort,
            ),
          ),
        ),
        if (n == null)
          EmptyState(
            icon: Icons.speaker_group_outlined,
            title: amp ? context.l10n.ampSlots : context.l10n.cabSlots,
            message: canUsePedal
                ? context.l10n.readSlotNamesHint
                : context.l10n.connectToSeeSlots(block: block),
          )
        else
          Card.outlined(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: <Widget>[
                for (int i = 0; i < n.length; i++) ...<Widget>[
                  if (i > 0) const Divider(height: 1),
                  ListTile(
                    leading: CircleAvatar(
                      radius: 18,
                      backgroundColor: theme.colorScheme.secondaryContainer,
                      foregroundColor: theme.colorScheme.onSecondaryContainer,
                      child: Text(
                        '${i + 1}',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: theme.colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                    title: Text(n[i]),
                    subtitle: links[i] == null
                        ? null
                        : Text(context.l10n.fromYourLibrary(name: links[i]!)),
                    // The label would take most of a phone's row.
                    trailing: MediaQuery.sizeOf(context).width < 600
                        ? IconButton(
                            tooltip: context.l10n.loadFromLibrary,
                            onPressed: canLoad ? () => onLoadSlot(i) : null,
                            icon: const Icon(Icons.upload_file_outlined),
                          )
                        : TextButton(
                            onPressed: canLoad ? () => onLoadSlot(i) : null,
                            child: Text(context.l10n.loadFromLibrary),
                          ),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

/// Picks one of the 20 slots; null when cancelled.
Future<int?> chooseSlot(
  BuildContext context,
  String block,
  String file,
  List<String> names,
  Map<int, String> links,
) => showDialog<int>(
  context: context,
  builder: (BuildContext context) => SimpleDialog(
    title: Text(context.l10n.sendToWhichSlot(file: file, block: block)),
    children: <Widget>[
      for (int i = 0; i < names.length; i++)
        SimpleDialogOption(
          onPressed: () => Navigator.pop(context, i),
          child: Text(
            '${i + 1}.  ${names[i]}'
            '${links[i] == null ? '' : '  ${context.l10n.fromNameParen(name: links[i]!)}'}',
          ),
        ),
    ],
  ),
);

/// Picks a library file for slot [slot]; null when cancelled.
Future<LibraryItem?> chooseItem(
  BuildContext context,
  String block,
  int slot,
  List<LibraryItem> items,
) => showDialog<LibraryItem>(
  context: context,
  builder: (BuildContext context) => SimpleDialog(
    title: Text(context.l10n.putWhichFile(block: block, slot: slot + 1)),
    children: <Widget>[
      for (final LibraryItem it in items)
        SimpleDialogOption(
          onPressed: () => Navigator.pop(context, it),
          child: Text(it.name),
        ),
    ],
  ),
);

/// Asks for the name shown on the pedal and confirms; null when cancelled.
Future<String?> confirmSlotUpload(
  BuildContext context,
  int slot,
  String current,
  String suggested, {
  String block = 'CAB',
}) {
  final TextEditingController name = TextEditingController(
    text: sanitizeIrName(suggested),
  );
  return showDialog<String>(
    context: context,
    builder: (BuildContext context) => AlertDialog(
      icon: const Icon(Icons.warning_amber_rounded),
      title: Text(context.l10n.replaceSlotTitle(block: block, slot: slot + 1)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            block == 'AMP'
                ? context.l10n.replaceWarnAmp(current: current)
                : context.l10n.replaceWarnCab(current: current),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: name,
            maxLength: irNameMaxLength,
            decoration: InputDecoration(
              labelText: context.l10n.nameOnPedal,
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(context.l10n.cancel),
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: name,
          builder: (BuildContext context, TextEditingValue v, _) =>
              FilledButton(
                onPressed: sanitizeIrName(v.text).trim().isEmpty
                    ? null
                    : () => Navigator.pop(context, sanitizeIrName(v.text)),
                child: Text(context.l10n.replaceAction),
              ),
        ),
      ],
    ),
  );
}

/// Asks for a new file name; null when cancelled.
Future<String?> askRename(BuildContext context, String current) {
  final TextEditingController name = TextEditingController(text: current);
  return showDialog<String>(
    context: context,
    builder: (BuildContext context) => AlertDialog(
      title: Text(context.l10n.renameAction),
      content: TextField(
        controller: name,
        autofocus: true,
        decoration: InputDecoration(
          labelText: context.l10n.nameInLibrary,
          border: OutlineInputBorder(),
        ),
        onSubmitted: (String v) => Navigator.pop(context, v),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, name.text),
          child: Text(context.l10n.renameAction),
        ),
      ],
    ),
  );
}

/// Confirms deleting a library file.
Future<bool> confirmDelete(BuildContext context, String name) async =>
    await showDialog<bool>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Text(context.l10n.deleteFromLibraryTitle(name: name)),
        content: Text(context.l10n.deleteFromLibraryWarn),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(context.l10n.deleteAction),
          ),
        ],
      ),
    ) ??
    false;
