// SPDX-License-Identifier: GPL-3.0-only

import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../sync/firewall.dart';
import '../sync/sync_service.dart';

/// Turns syncing on, pairs devices and shows how each pairing is doing.
/// Pairing requests from other devices are asked here, so the page must be
/// open on the device being paired.
class SyncPage extends StatefulWidget {
  const SyncPage({super.key, required this.service});

  final SyncService service;

  @override
  State<SyncPage> createState() => _SyncPageState();
}

class _SyncPageState extends State<SyncPage> {
  SyncService get _s => widget.service;
  bool _pairing = false;
  Firewall? _firewall;
  bool _opening = false;

  @override
  void initState() {
    super.initState();
    _s.onPairRequest = (String name, String code) =>
        _askCode(name, code, incoming: true);
    activeFirewall().then((Firewall? f) {
      if (mounted) {
        setState(() => _firewall = f);
      }
    });
  }

  Future<void> _openFirewall(Firewall f) async {
    setState(() => _opening = true);
    final ScaffoldMessengerState m = ScaffoldMessenger.of(context);
    final AppLocalizations l = context.l10n;
    final String? error = await openFirewall(f);
    if (error == null) {
      await _s.markFirewallOpened(f.name);
    }
    m.showSnackBar(
      SnackBar(
        content: Text(
          error == null
              ? l.syncGotThrough(firewall: f.label)
              : l.firewallNotChanged(reason: error),
        ),
      ),
    );
    if (mounted) {
      setState(() => _opening = false);
    }
  }

  Widget _firewallCard(ThemeData theme, Firewall f) => Padding(
    padding: const EdgeInsets.only(top: 16),
    child: Card.filled(
      margin: EdgeInsets.zero,
      color: theme.colorScheme.tertiaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              context.l10n.firewallIsOn(firewall: f.label),
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.onTertiaryContainer,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              context.l10n.firewallExplain(port: syncPort),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onTertiaryContainer,
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _opening ? null : () => _openFirewall(f),
              icon: const Icon(Icons.shield_outlined),
              label: Text(context.l10n.letSyncThrough),
            ),
          ],
        ),
      ),
    ),
  );

  @override
  void dispose() {
    _s.onPairRequest = null;
    super.dispose();
  }

  Future<bool> _askCode(
    String name,
    String code, {
    bool incoming = false,
  }) async {
    if (!mounted) {
      return false;
    }
    final ThemeData theme = Theme.of(context);
    return await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) => AlertDialog(
            title: Text(
              incoming
                  ? context.l10n.wantsToPair(name: name)
                  : context.l10n.pairWith(name: name),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(context.l10n.checkSameCode(name: name)),
                const SizedBox(height: 16),
                Center(
                  child: SelectableText(
                    '${code.substring(0, 3)} ${code.substring(3)}',
                    style: theme.textTheme.displaySmall?.copyWith(
                      fontFeatures: const <FontFeature>[
                        FontFeature.tabularFigures(),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  context.l10n.codesDifferHint,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
            actions: <Widget>[
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(context.l10n.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(context.l10n.codesMatch),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _pair(NearbyDevice d) async {
    setState(() => _pairing = true);
    final ScaffoldMessengerState m = ScaffoldMessenger.of(context);
    final AppLocalizations l = context.l10n;
    try {
      final SyncPeer? p = await _s.pair(
        d,
        (String name, String code) => _askCode(name, code),
      );
      m.showSnackBar(
        SnackBar(
          content: Text(p == null ? l.notPairedNo : l.pairedWith(name: p.name)),
        ),
      );
    } on Object catch (e) {
      m.showSnackBar(SnackBar(content: Text(l.notPairedError(reason: '$e'))));
    } finally {
      if (mounted) {
        setState(() => _pairing = false);
      }
    }
  }

  Future<void> _forget(SyncPeer p) async {
    final bool? yes = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Text(context.l10n.forgetTitle(name: p.name)),
        content: Text(context.l10n.forgetWarn),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(context.l10n.forgetAction),
          ),
        ],
      ),
    );
    if (yes == true) {
      await _s.forget(p.id);
    }
  }

  Future<void> _rename() async {
    final TextEditingController c = TextEditingController(text: _s.name);
    final String? to = await showDialog<String>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Text(context.l10n.nameOfThisDevice),
        content: TextField(
          controller: c,
          autofocus: true,
          maxLength: 40,
          onSubmitted: (String v) => Navigator.pop(context, v),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, c.text),
            child: Text(context.l10n.save),
          ),
        ],
      ),
    );
    c.dispose();
    if (to != null) {
      await _s.rename(to);
    }
  }

  /// Desktop systems may block devices that call in.
  String _firewallHint() => Platform.isLinux && _firewall == null
      ? '\n\n${context.l10n.firewallHintLinux(port: syncPort)}'
      : Platform.isWindows || Platform.isMacOS
      ? '\n\n${context.l10n.firewallHintDesktop}'
      : '';

  String _ago(DateTime t) {
    final Duration d = DateTime.now().difference(t);
    return d.inSeconds < 60
        ? context.l10n.justNow
        : d.inMinutes < 60
        ? context.l10n.minutesAgo(n: d.inMinutes)
        : d.inHours < 24
        ? context.l10n.hoursAgo(n: d.inHours)
        : context.l10n.daysAgo(n: d.inDays);
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.syncDevicesTitle)),
      body: ListenableBuilder(
        listenable: _s,
        builder: (BuildContext context, _) {
          final List<NearbyDevice> strangers = <NearbyDevice>[
            for (final NearbyDevice d in _s.nearby.values)
              if (!_s.peers.containsKey(d.id)) d,
          ];
          return ListView(
            padding: const EdgeInsets.all(24),
            children: <Widget>[
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Card.outlined(
                        margin: EdgeInsets.zero,
                        child: Column(
                          children: <Widget>[
                            SwitchListTile(
                              title: Text(context.l10n.keepInSync),
                              subtitle: Text(context.l10n.keepInSyncHelp),
                              value: _s.enabled,
                              onChanged: (bool on) => _s.setEnabled(on),
                            ),
                            const Divider(height: 1),
                            ListTile(
                              leading: const Icon(Icons.badge_outlined),
                              title: Text(_s.name),
                              subtitle: Text(context.l10n.howOthersSeeThis),
                              trailing: IconButton(
                                tooltip: context.l10n.renameTooltip,
                                onPressed: _rename,
                                icon: const Icon(Icons.edit_outlined),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (_s.enabled &&
                          _firewall != null &&
                          _s.firewallOpened != _firewall!.name)
                        _firewallCard(theme, _firewall!),
                      if (_s.enabled) ...<Widget>[
                        const SizedBox(height: 24),
                        Text(
                          context.l10n.pairedDevices,
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        if (_s.peers.isEmpty)
                          Text(
                            context.l10n.noneYetPair,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          )
                        else
                          Card.outlined(
                            margin: EdgeInsets.zero,
                            clipBehavior: Clip.antiAlias,
                            child: Column(
                              children: <Widget>[
                                for (final SyncPeer p in _s.peers.values)
                                  ListTile(
                                    leading: Icon(
                                      _s.nearby.containsKey(p.id)
                                          ? Icons.devices
                                          : Icons.devices_other_outlined,
                                    ),
                                    title: Text(p.name),
                                    subtitle: Text(
                                      <String>[
                                        _s.nearby.containsKey(p.id)
                                            ? context.l10n.onThisNetwork
                                            : context.l10n.notInSight,
                                        if (p.lastSync != null)
                                          context.l10n.lastSynced(
                                            when: _ago(p.lastSync!),
                                          ),
                                        if (p.lastError != null) p.lastError!,
                                      ].join(' · '),
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    trailing: IconButton(
                                      tooltip: context.l10n.forgetTooltip,
                                      onPressed: () => _forget(p),
                                      icon: const Icon(Icons.link_off),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        const SizedBox(height: 24),
                        Text(
                          context.l10n.otherDevicesOnNetwork,
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        if (strangers.isEmpty)
                          Row(
                            children: <Widget>[
                              const SizedBox.square(
                                dimension: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  '${context.l10n.lookingForDevices}'
                                  '${_firewallHint()}',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ),
                            ],
                          )
                        else
                          Card.outlined(
                            margin: EdgeInsets.zero,
                            clipBehavior: Clip.antiAlias,
                            child: Column(
                              children: <Widget>[
                                for (final NearbyDevice d in strangers)
                                  ListTile(
                                    leading: const Icon(Icons.devices_other),
                                    title: Text(d.name),
                                    trailing: FilledButton.tonal(
                                      onPressed: _pairing
                                          ? null
                                          : () => _pair(d),
                                      child: Text(context.l10n.pairAction),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
