// SPDX-License-Identifier: GPL-3.0-only

import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'package:path_provider/path_provider.dart';

import '../app_update.dart';
import '../app_version.dart';
import '../assistant/assistant.dart';
import '../assistant/providers.dart';
import '../../l10n/l10n.dart';
import 'editor_settings.dart';

/// The app's settings, one card per subject.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, this.log});

  /// The session log; null where it is not at hand (the assistant panel).
  /// shortcut: a snapshot when the page opens, lines added later need a reopen.
  final List<String>? log;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.settingsTitle)),
    body: ListView(
      padding: const EdgeInsets.all(24),
      children: <Widget>[
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: const AssistantSettingsCard(),
          ),
        ),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: const Padding(
              padding: EdgeInsets.only(top: 16),
              child: EditorSettingsCard(),
            ),
          ),
        ),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: const Padding(
              padding: EdgeInsets.only(top: 16),
              child: LanguageSettingsCard(),
            ),
          ),
        ),
        if (zoomAvailable)
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: const Padding(
                padding: EdgeInsets.only(top: 16),
                child: ZoomSettingsCard(),
              ),
            ),
          ),
        if (updateCheckBuilt)
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: const Padding(
                padding: EdgeInsets.only(top: 16),
                child: AppUpdatesCard(),
              ),
            ),
          ),
        if (log != null)
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: LogCard(lines: log!),
              ),
            ),
          ),
      ],
    ),
  );
}

/// Where the assistant's requests go: an OpenAI-compatible service.
class AssistantSettingsCard extends StatefulWidget {
  const AssistantSettingsCard({super.key});

  @override
  State<AssistantSettingsCard> createState() => _AssistantSettingsCardState();
}

class _AssistantSettingsCardState extends State<AssistantSettingsCard> {
  final TextEditingController _url = TextEditingController();
  final TextEditingController _model = TextEditingController();
  final TextEditingController _key = TextEditingController();

  /// An [AiProvider.id], or empty for a custom address.
  String _provider = '';
  bool _autoWrite = false;
  bool _loaded = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    AssistantSettings.load().then((AssistantSettings s) {
      if (!mounted) {
        return;
      }
      setState(() {
        // Settings saved before the provider list match it by address.
        _provider =
            aiProvider(s.provider)?.id ??
            aiProviders
                .where((AiProvider p) => p.baseUrl == s.baseUrl.trim())
                .firstOrNull
                ?.id ??
            '';
        _autoWrite = s.autoWrite;
        _url.text = s.baseUrl;
        _model.text = s.model;
        _key.text = s.apiKey;
        _loaded = true;
      });
    });
  }

  @override
  void dispose() {
    _url.dispose();
    _model.dispose();
    _key.dispose();
    super.dispose();
  }

  AssistantSettings get _settings => AssistantSettings(
    provider: _provider,
    baseUrl: _url.text,
    model: _model.text,
    apiKey: _key.text,
    autoWrite: _autoWrite,
  );

  /// Picking a provider fills its address and default model; both stay
  /// editable.
  void _pick(String? id) {
    final AiProvider? p = aiProvider(id ?? '');
    setState(() {
      _provider = p?.id ?? '';
      if (p != null) {
        _url.text = p.baseUrl;
        _model.text = p.model;
      }
    });
  }

  Future<void> _save() async {
    final AppLocalizations l = context.l10n;
    setState(() => _saving = true);
    String done;
    try {
      await _settings.save();
      done = l.assistantSettingsSaved;
    } catch (e) {
      done = l.couldNotSaveAssistant(reason: '$e');
    }
    if (mounted) {
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(done)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AiProvider? provider = aiProvider(_provider);
    return Card.outlined(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: !_loaded
            ? const SizedBox(
                height: 80,
                child: Center(child: CircularProgressIndicator()),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const Icon(Icons.auto_awesome),
                      const SizedBox(width: 12),
                      Text(
                        context.l10n.assistant,
                        style: theme.textTheme.titleMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.l10n.assistantCardHelp,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownMenu<String>(
                    initialSelection: _provider,
                    label: Text(context.l10n.serviceField),
                    expandedInsets: EdgeInsets.zero,
                    enableFilter: true,
                    requestFocusOnTap: true,
                    menuHeight: 360,
                    onSelected: _pick,
                    dropdownMenuEntries: <DropdownMenuEntry<String>>[
                      for (final AiProvider p in aiProviders)
                        DropdownMenuEntry<String>(value: p.id, label: p.name),
                      DropdownMenuEntry<String>(
                        value: '',
                        label: context.l10n.otherOpenAi,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Known services keep their address out of the way; a
                  // custom or local one is the user's to type.
                  if (provider == null || provider.local) ...<Widget>[
                    TextField(
                      controller: _url,
                      decoration: InputDecoration(
                        labelText: context.l10n.addressField,
                        hintText: 'https://…/v1',
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  TextField(
                    controller: _model,
                    decoration: InputDecoration(
                      labelText: context.l10n.modelField,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _key,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: provider?.local ?? false
                          ? context.l10n.apiKeyLocal
                          : context.l10n.apiKey,
                      helperText: context.l10n.keyKeptPlain,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  if (provider != null && provider.keyUrl.isNotEmpty)
                    _KeyLink(url: provider.keyUrl),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _autoWrite,
                    onChanged: (bool v) => setState(() => _autoWrite = v),
                    title: Text(context.l10n.autoWriteTitle),
                    subtitle: Text(context.l10n.autoWriteHelp),
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton(
                      onPressed: _saving ? null : _save,
                      child: Text(context.l10n.save),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

/// Where to create a key, to select or copy; the app opens no browser.
class _KeyLink extends StatelessWidget {
  const _KeyLink({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: <Widget>[
          Text(context.l10n.getKeyAt, style: theme.textTheme.bodySmall),
          Flexible(
            child: SelectableText(
              url,
              maxLines: 1,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ),
          IconButton(
            tooltip: context.l10n.copyAddress,
            iconSize: 18,
            visualDensity: VisualDensity.compact,
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: url));
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(context.l10n.addressCopied)),
                );
              }
            },
            icon: const Icon(Icons.copy),
          ),
        ],
      ),
    );
  }
}

/// The session log, copied whole into bug reports.
class LogCard extends StatelessWidget {
  const LogCard({super.key, required this.lines});
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        initiallyExpanded: true,
        title: Text(context.l10n.logTitle),
        subtitle: Text(context.l10n.logLines(count: lines.length)),
        children: <Widget>[
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: lines.isEmpty
                  ? null
                  : () => Clipboard.setData(
                      ClipboardData(
                        text:
                            '${Platform.operatingSystem} '
                            '${Platform.operatingSystemVersion}\n'
                            '${lines.join('\n')}',
                      ),
                    ),
              icon: const Icon(Icons.copy, size: 18),
              label: Text(context.l10n.copyForBugReport),
            ),
          ),
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxHeight: 240),
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: SingleChildScrollView(
              reverse: true,
              child: SelectableText(
                lines.join('\n'),
                style: theme.textTheme.bodySmall?.copyWith(
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Whether the app tells of new versions of itself.
class AppUpdatesCard extends StatefulWidget {
  const AppUpdatesCard({super.key, this.updates});

  /// Where the choice is kept; the app's own file by default.
  final AppUpdates? updates;

  @override
  State<AppUpdatesCard> createState() => _AppUpdatesCardState();
}

class _AppUpdatesCardState extends State<AppUpdatesCard> {
  AppUpdates? _u;
  bool? _on;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final AppUpdates u =
          widget.updates ??
          AppUpdates(
            File(
              '${(await getApplicationSupportDirectory()).path}'
              '${Platform.pathSeparator}app-update.json',
            ),
          );
      final bool on = await u.enabled();
      if (mounted) {
        setState(() {
          _u = u;
          _on = on;
        });
      }
    } on Exception {
      // no app folders here: the switch stays off
    }
  }

  @override
  Widget build(BuildContext context) => Card.outlined(
    margin: EdgeInsets.zero,
    child: SwitchListTile(
      secondary: const Icon(Icons.system_update_outlined),
      title: Text(context.l10n.tellMeNewVersion),
      subtitle: Text(context.l10n.updateCardHelp(version: appVersion)),
      value: _on ?? false,
      onChanged: _u == null
          ? null
          : (bool v) async {
              setState(() => _on = v);
              await _u!.setEnabled(v);
            },
    ),
  );
}
