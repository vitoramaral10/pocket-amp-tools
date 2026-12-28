// SPDX-License-Identifier: GPL-3.0-only

import 'dart:convert';
import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_amp_tools/l10n/l10n.dart';
import 'package:pocket_amp_tools/src/library/library.dart';
import 'package:pocket_amp_tools/src/presets/mefcs.dart';
import 'package:pocket_amp_tools/src/presets/preset_backup.dart';
import 'package:pocket_amp_tools/src/presets/setlist.dart';
import 'package:pocket_amp_tools/src/ui/backups_page.dart';
import 'package:pocket_amp_tools/src/ui/editor_settings.dart';
import 'package:pocket_amp_tools/src/ui/home_page.dart';
import 'package:pocket_amp_tools/src/ui/library_page.dart';
import 'package:pocket_amp_tools/src/ui/presets_page.dart';

import 'support/fake_pedal.dart';

Map<String, Object?> _arb(String lang) =>
    jsonDecode(File('lib/l10n/app_$lang.arb').readAsStringSync())
        as Map<String, Object?>;

/// `{name}` placeholders of a message, plural bodies included.
Set<String> _placeholders(String message) => <String>{
  for (final RegExpMatch m in RegExp(
    r'\{([A-Za-z_]\w*)\s*[},]',
  ).allMatches(message))
    if (!<String>{'plural', 'other'}.contains(m[1])) m[1]!,
};

const List<String> _languages = <String>['pt', 'es'];

void main() {
  group('the translations', () {
    final Map<String, Object?> en = _arb('en');
    final Iterable<String> keys = en.keys.where(
      (String k) => !k.startsWith('@'),
    );

    for (final String lang in _languages) {
      test('$lang has every text of English, and nothing else', () {
        final Map<String, Object?> t = _arb(lang);
        final Set<String> have = t.keys
            .where((String k) => !k.startsWith('@'))
            .toSet();
        expect(have.difference(keys.toSet()), isEmpty, reason: 'extra');
        expect(keys.toSet().difference(have), isEmpty, reason: 'missing');
        expect(t['@@locale'], lang);
      });

      test('$lang keeps the placeholders of each text', () {
        final Map<String, Object?> t = _arb(lang);
        for (final String k in keys) {
          if (k == '@@locale') {
            continue;
          }
          expect(
            _placeholders(t[k]! as String),
            _placeholders(en[k]! as String),
            reason: k,
          );
          expect((t[k]! as String).trim(), isNotEmpty, reason: k);
        }
      });
    }

    test('a text with placeholders describes them in the template', () {
      for (final String k in keys) {
        if (k == '@@locale') {
          continue;
        }
        final Set<String> ph = _placeholders(en[k]! as String);
        final Object? meta = en['@$k'];
        final Set<String> declared = meta is Map<String, Object?>
            ? (meta['placeholders']! as Map<String, Object?>).keys.toSet()
            : <String>{};
        expect(declared, ph, reason: k);
      }
    });

    test(
      'the settings offer exactly the languages the app is translated to',
      () {
        expect(
          EditorSettings.languages.toSet(),
          AppLocalizations.supportedLocales
              .map((Locale l) => l.languageCode)
              .toSet(),
        );
      },
    );
  });

  group('in the app', () {
    Future<PresetWorkspace> open(
      WidgetTester tester,
      Locale? locale, {
      Size size = const Size(1000, 900),
    }) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final Uint8List a = demoBank();
      final PresetWorkspace w = PresetWorkspace()
        ..load(
          PresetBackup(
            identity: 'Pocket AMP_105',
            created: DateTime.utc(2026),
            presets: Uint8List.sublistView(a, 0, eqTableAddress),
            eq: Uint8List.sublistView(a, eqTableAddress),
          ),
          'test',
        );
      w.details.setlists.add(
        Setlist('Sábado', <SetlistEntry>[SetlistEntry(4, 'Drop D')]),
      );
      w.details.metas[4]
        ..name = 'Heavy'
        ..rating = 4;
      await tester.pumpWidget(
        MaterialApp(
          locale: locale,
          localizationsDelegates: const <LocalizationsDelegate<Object>>[
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: LivePage(
              workspace: w,
              canUsePedal: true,
              busy: false,
              onRead: () {},
              onEdit: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      return w;
    }

    testWidgets('English is the default for a language it does not have', (
      WidgetTester tester,
    ) async {
      await open(tester, const Locale('fr'));
      expect(find.text('80 presets'), findsOneWidget);
    });

    for (final (String lang, String presets, String edit, String setlist)
        in <(String, String, String, String)>[
          ('pt', '80 presets', 'Editar', 'Editar setlists…'),
          ('es', '80 presets', 'Editar', 'Editar setlists…'),
        ]) {
      testWidgets('Live and setlists speak $lang, and fit', (
        WidgetTester tester,
      ) async {
        final PresetWorkspace w = await open(tester, Locale(lang));
        expect(find.text(presets), findsOneWidget);
        expect(find.text(edit), findsOneWidget);
        expect(find.text('Edit'), findsNothing);

        await tester.tap(find.byTooltip('Setlist'));
        await tester.pumpAndSettle();
        expect(find.text(setlist), findsOneWidget);
        await tester.tap(find.text('Sábado'), warnIfMissed: false);
        await tester.pumpAndSettle();
        expect(w.activeSetlist!.name, 'Sábado');
        expect(
          find.text(lang == 'pt' ? 'Próxima' : 'Siguiente'),
          findsOneWidget,
        );
        expect(find.text('Next'), findsNothing);

        await tester.tap(find.byTooltip('Setlist'));
        await tester.pumpAndSettle();
        await tester.tap(find.text(setlist));
        await tester.pumpAndSettle();
        expect(
          find.text(lang == 'pt' ? 'Número do preset' : 'Número de preset'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      });

      for (final (String lang, String count) in <(String, String)>[
        ('pt', '80 presets'),
        ('es', '80 presets'),
      ]) {
        testWidgets('the Presets page speaks $lang', (
          WidgetTester tester,
        ) async {
          tester.view.physicalSize = const Size(1200, 900);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);
          final Uint8List a = demoBank();
          final PresetWorkspace w = PresetWorkspace()
            ..load(
              PresetBackup(
                identity: 'Pocket AMP_105',
                created: DateTime.utc(2026),
                presets: Uint8List.sublistView(a, 0, eqTableAddress),
                eq: Uint8List.sublistView(a, eqTableAddress),
              ),
              'test',
            );
          await tester.pumpWidget(
            MaterialApp(
              locale: Locale(lang),
              localizationsDelegates: const <LocalizationsDelegate<Object>>[
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: PresetsPage(
                  workspace: w,
                  canUsePedal: false,
                  busy: false,
                  task: null,
                  fraction: null,
                  message: null,
                  messageIsError: false,
                  onRead: () {},
                  onOpen: () {},
                  onSave: () {},
                  onWrite: () {},
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(find.text(count), findsOneWidget);
          expect(find.text('Preset volume'), findsNothing);

          await tester.sendKeyEvent(LogicalKeyboardKey.f2);
          await tester.pumpAndSettle();
          expect(
            find.text(lang == 'pt' ? 'Ir para o preset' : 'Ir al preset'),
            findsOneWidget,
          );
          expect(find.text('Go to preset'), findsNothing);
          expect(tester.takeException(), isNull);
        });
      }

      testWidgets('the Library page speaks $lang', (WidgetTester tester) async {
        await tester.pumpWidget(
          MaterialApp(
            locale: Locale(lang),
            localizationsDelegates: const <LocalizationsDelegate<Object>>[
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: LibraryPage(
                kind: LibraryKind.cab,
                onKind: (_) {},
                items: const <LibraryItem>[],
                links: const <int, String>{},
                names: null,
                canUsePedal: false,
                busy: false,
                task: null,
                fraction: null,
                message: null,
                messageIsError: false,
                onReadNames: () {},
                onImport: () {},
                onRename: (_) {},
                onDelete: (_) {},
                onSendItem: (_) {},
                onLoadSlot: (_) {},
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Biblioteca'), findsOneWidget);
        expect(find.text('Library'), findsNothing);
        expect(
          find.text(lang == 'pt' ? 'Gabinetes' : 'Pantallas'),
          findsOneWidget,
        );
        expect(
          find.text(lang == 'pt' ? 'Nenhuma IR ainda' : 'Aún no hay IR'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      });

      testWidgets('the Backups page speaks $lang', (WidgetTester tester) async {
        await tester.pumpWidget(
          MaterialApp(
            locale: Locale(lang),
            localizationsDelegates: const <LocalizationsDelegate<Object>>[
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: BackupsPage(
                list: () async => <(File, PresetBackup?, String?)>[],
                canRestore: false,
                onEdit: (_, _) {},
                onRestore: (_, _) {},
                onRestoreRaw: (_) {},
                onSaveNew: () async {},
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          find.text(
            lang == 'pt' ? 'Nenhum backup ainda.' : 'Aún no hay copias.',
          ),
          findsOneWidget,
        );
        expect(find.text('No backups yet.'), findsNothing);
        expect(tester.takeException(), isNull);
      });

      testWidgets('the update confirmation speaks $lang', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(
          MaterialApp(
            locale: Locale(lang),
            localizationsDelegates: const <LocalizationsDelegate<Object>>[
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(
              body: ConfirmUpdateDialog(
                from: 'V0.05',
                to: 'V0.07',
                rebrand: 'PIXIE1',
                family: 'Pocket AMP',
                official: false,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          find.text(
            lang == 'pt'
                ? 'Gravar o novo firmware?'
                : '¿Escribir el nuevo firmware?',
          ),
          findsOneWidget,
        );
        expect(find.text('Write new firmware?'), findsNothing);
        expect(find.textContaining('PIXIE1'), findsWidgets);
        expect(tester.takeException(), isNull);
      });

      testWidgets('on a phone the $lang texts do not overflow', (
        WidgetTester tester,
      ) async {
        await open(tester, Locale(lang), size: const Size(360, 700));
        await tester.tap(find.byTooltip('Setlist'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Sábado'), warnIfMissed: false);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('Settings: the language changes the app at once and is kept', (
      WidgetTester tester,
    ) async {
      final Directory dir = Directory.systemTemp.createTempSync('lang');
      addTearDown(() => dir.deleteSync(recursive: true));
      const MethodChannel channel = MethodChannel(
        'plugins.flutter.io/path_provider',
      );
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            channel,
            (MethodCall call) async => dir.path,
          );
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null),
      );
      addTearDown(() => EditorSettings.language.value = null);
      tester.view.physicalSize = const Size(900, 1400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ValueListenableBuilder<String?>(
          valueListenable: EditorSettings.language,
          builder: (BuildContext context, String? code, _) => MaterialApp(
            locale: code == null ? null : Locale(code),
            localizationsDelegates: const <LocalizationsDelegate<Object>>[
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Builder(
                builder: (BuildContext context) => Column(
                  children: <Widget>[
                    Text(context.l10n.settingsTitle),
                    const LanguageSettingsCard(),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Settings'), findsOneWidget);

      await tester.runAsync(() => EditorSettings.setLanguage('pt'));
      await tester.pumpAndSettle();
      expect(find.text('Configurações'), findsOneWidget);
      expect(find.text('Idioma'), findsOneWidget);

      EditorSettings.language.value = null;
      await tester.runAsync(EditorSettings.loadLanguage);
      expect(EditorSettings.language.value, 'pt', reason: 'kept in a file');

      await tester.runAsync(() => EditorSettings.setLanguage(null));
      await tester.runAsync(EditorSettings.loadLanguage);
      expect(
        EditorSettings.language.value,
        isNull,
        reason: 'back to the system',
      );
    });
  });
}
