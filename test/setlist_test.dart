import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_amp_tools/src/presets/mefcs.dart';
import 'package:pocket_amp_tools/src/presets/preset_backup.dart';
import 'package:pocket_amp_tools/src/presets/preset_meta.dart';
import 'package:pocket_amp_tools/src/presets/setlist.dart';
import 'package:pocket_amp_tools/src/sync/sync_data.dart';
import 'package:pocket_amp_tools/src/ui/presets_page.dart';

import 'support/fake_pedal.dart';

Uint8List _j(Object o) => utf8.encode(jsonEncode(o));

PresetDetails _withSetlist() => PresetDetails()
  ..setlists.add(
    Setlist('Saturday', <SetlistEntry>[
      SetlistEntry(4, 'Drop D'),
      SetlistEntry(0),
      SetlistEntry(4, 'again, clean'),
    ]),
  );

void main() {
  group('the model', () {
    test('survives the details file, in order, duplicates and notes', () {
      final PresetDetails a = _withSetlist();
      final PresetDetails b = PresetDetails()
        ..fromJson(jsonDecode(jsonEncode(a.toJson())));
      expect(b.setlists, hasLength(1));
      expect(b.setlists[0].name, 'Saturday');
      expect(
        <int>[for (final SetlistEntry e in b.setlists[0].entries) e.slot],
        <int>[4, 0, 4],
      );
      expect(b.setlists[0].entries[2].note, 'again, clean');
    });

    test('a file without setlists writes no key and keeps none', () {
      expect(PresetDetails().toJson().containsKey('setlists'), isFalse);
      final PresetDetails d = _withSetlist()
        ..fromJson(<String, Object?>{'setlists': <Object>[]});
      expect(d.setlists, isEmpty);
    });

    test('odd values in the app\'s own file are dropped, not fatal', () {
      final List<Setlist> l = parseSetlists(<Object?>[
        <String, Object?>{
          'name': 'Ok',
          'entries': <Object?>[
            <String, Object?>{'slot': 3},
            <String, Object?>{'slot': 0},
            <String, Object?>{'slot': 81},
            'x',
            <String, Object?>{'slot': 5, 'note': 7},
          ],
        },
        <String, Object?>{'name': '', 'entries': <Object?>[]},
        42,
      ]);
      expect(l, hasLength(1));
      expect(l[0].entries.map((SetlistEntry e) => e.slot), <int>[2]);
    });
  });

  group('sync', () {
    late Directory tmp;
    late SyncData data;
    setUp(() {
      tmp = Directory.systemTemp.createTempSync('setlist_sync_');
      data = SyncData(
        library: Directory('${tmp.path}/Library'),
        backups: tmp,
        details: PresetDetails(),
      );
    });
    tearDown(() => tmp.deleteSync(recursive: true));

    test('setlists travel as one item and come back the same', () async {
      expect((await data.scan()).containsKey('setlists'), isFalse);
      final PresetDetails mine = _withSetlist();
      final SyncData other = SyncData(
        library: Directory('${tmp.path}/L2'),
        backups: tmp,
        details: mine,
      );
      final String hash = (await other.scan())['setlists']!;

      await data.write('setlists', await other.read('setlists'));

      expect(data.details.setlists[0].entries[0].note, 'Drop D');
      expect((await data.scan())['setlists'], hash);
      await data.delete('setlists');
      expect(data.details.setlists, isEmpty);
    });

    test('what another device sends is checked strictly', () async {
      for (final Object bad in <Object>[
        <String, Object>{},
        <Object>[
          <String, Object>{'name': 'x'},
        ],
        <Object>[
          <String, Object>{
            'name': 'x',
            'entries': <Object>[
              <String, Object>{'slot': 81},
            ],
          },
        ],
        <Object>[
          <String, Object>{
            'name': 'x',
            'entries': <Object>[
              <String, Object>{'slot': 1, 'note': 'n' * 201},
            ],
          },
        ],
        <Object>[
          for (int i = 0; i <= maxSetlists; i++)
            <String, Object>{'name': 'n$i', 'entries': <Object>[]},
        ],
      ]) {
        await expectLater(
          data.write('setlists', _j(bad)),
          throwsA(isA<FormatException>()),
          reason: jsonEncode(bad).characters.take(40).toString(),
        );
      }
      expect(data.details.setlists, isEmpty);
    });
  });

  group('Live', () {
    Future<PresetWorkspace> open(WidgetTester tester) async {
      tester.view.physicalSize = const Size(1000, 900);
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
      w.details.setlists.addAll(_withSetlist().setlists);
      w.details.metas[4].name = 'Heavy';
      w.details.metas[0].name = 'Clean';
      await tester.pumpWidget(
        MaterialApp(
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
      await tester.pump();
      return w;
    }

    Future<void> pick(WidgetTester tester, String item) async {
      await tester.tap(find.byTooltip('Setlist'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(item));
      await tester.pumpAndSettle();
    }

    testWidgets('a setlist replaces the grid, in order, with its notes', (
      WidgetTester tester,
    ) async {
      final PresetWorkspace w = await open(tester);
      await pick(tester, 'Saturday');

      expect(w.activeSetlist!.name, 'Saturday');
      expect(w.selected, 4, reason: 'the first song is on the pedal');
      expect(find.text('P05  ·  Drop D'), findsOneWidget);
      expect(find.text('P05  ·  again, clean'), findsOneWidget);
      expect(find.text('P02'), findsNothing, reason: 'no grid of every slot');
    });

    testWidgets('Next, Previous and the arrows walk the list', (
      WidgetTester tester,
    ) async {
      final PresetWorkspace w = await open(tester);
      await pick(tester, 'Saturday');

      await tester.tap(find.text('Next'));
      await tester.pump();
      expect((w.livePos, w.selected), (1, 0));
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect((w.livePos, w.selected), (2, 4), reason: 'a repeated preset');
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(w.livePos, 2, reason: 'stops at the last song');
      expect(
        tester
            .widget<FilledButton>(find.widgetWithText(FilledButton, 'Next'))
            .onPressed,
        isNull,
      );
      await tester.tap(find.text('Previous'));
      await tester.pump();
      expect(w.livePos, 1);
    });

    testWidgets('a tap on a song plays it and writes nothing', (
      WidgetTester tester,
    ) async {
      final PresetWorkspace w = await open(tester);
      final Uint8List before = Uint8List.fromList(w.draft!.presets);
      await pick(tester, 'Saturday');

      await tester.tap(find.text('Clean').last);
      await tester.pump();

      expect((w.livePos, w.selected), (1, 0));
      expect(w.draft!.presets, before);
    });

    testWidgets('All presets goes back to the filtered grid', (
      WidgetTester tester,
    ) async {
      final PresetWorkspace w = await open(tester);
      await pick(tester, 'Saturday');
      await pick(tester, 'All presets (filter)');
      expect(w.activeSetlist, isNull);
      expect(find.text('P02'), findsOneWidget);
    });

    testWidgets('the editor adds, notes, orders and removes songs', (
      WidgetTester tester,
    ) async {
      final PresetWorkspace w = await open(tester);
      await tester.tap(find.byTooltip('Setlist'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Edit setlists…'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('New setlist'));
      await tester.pumpAndSettle();
      expect(w.details.setlists.map((Setlist s) => s.name), <String>[
        'Saturday',
        'Setlist 2',
      ]);
      await tester.enterText(
        find.widgetWithText(TextField, 'Preset number'),
        '12',
      );
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, 'Add'));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Add the open preset'));
      await tester.pumpAndSettle();
      final Setlist added = w.details.setlists[1];
      expect(added.entries.map((SetlistEntry e) => e.slot), <int>[11, 0]);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Name'),
        'Sunday',
      );
      expect(added.name, 'Sunday');

      await tester.tap(find.byTooltip('Remove from the setlist').first);
      await tester.pumpAndSettle();
      expect(added.entries.map((SetlistEntry e) => e.slot), <int>[0]);

      await tester.tap(find.byTooltip('Remove this setlist'));
      await tester.pumpAndSettle();
      expect(w.details.setlists.map((Setlist s) => s.name), <String>[
        'Saturday',
      ]);
    });
  });
}
