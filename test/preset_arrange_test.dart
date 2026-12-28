import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_amp_tools/src/presets/mefcs.dart';
import 'package:pocket_amp_tools/src/presets/preset_arrange.dart';
import 'package:pocket_amp_tools/src/presets/preset_backup.dart';
import 'package:pocket_amp_tools/src/presets/preset_meta.dart';
import 'package:pocket_amp_tools/src/ui/presets_page.dart';

import 'support/fake_pedal.dart';

PresetBackup _bank([Uint8List? area]) {
  final Uint8List a = area ?? demoBank();
  return PresetBackup(
    identity: 'Pocket AMP_105',
    created: DateTime.utc(2026),
    presets: Uint8List.sublistView(a, 0, eqTableAddress),
    eq: Uint8List.sublistView(a, eqTableAddress),
  );
}

List<PresetMeta> _metas() => <PresetMeta>[
  for (int i = 0; i < presetCount; i++)
    PresetMeta(name: 'Sound $i', rating: i % 6),
];

void main() {
  test('copy writes the preset and its EQ over the target, source stays', () {
    final PresetBackup d = _bank();
    final PresetBackup was = d.copy();
    final List<PresetMeta> m = _metas();

    final Arranged r = arrange(d, m, ArrangeOp.copy, 3, 10);

    expect(r.slots, <int>[10]);
    expect(r.eqCarried, isTrue);
    expect(d.preset(10), was.preset(3));
    expect(d.eqRecord(10), was.eqRecord(3));
    expect(d.preset(3), was.preset(3));
    for (int i = 0; i < presetCount; i++) {
      if (i != 10) {
        expect(d.preset(i), was.preset(i), reason: 'P${i + 1}');
        expect(d.eqRecord(i), was.eqRecord(i), reason: 'EQ P${i + 1}');
      }
    }
    expect(m[10].name, 'Sound 3');
    expect(m[10].rating, 3);
  });

  test('copy keeps the details of the target when asked to', () {
    final PresetBackup d = _bank();
    final List<PresetMeta> m = _metas();
    arrange(d, m, ArrangeOp.copy, 3, 10, details: false);
    expect(m[10].name, 'Sound 10');
  });

  test('a copy does not share its details with the source', () {
    final PresetBackup d = _bank();
    final List<PresetMeta> m = _metas();
    arrange(d, m, ArrangeOp.copy, 3, 10);
    m[10].name = 'Changed';
    expect(m[3].name, 'Sound 3');
  });

  test('swap exchanges the presets, their EQ and their details', () {
    final PresetBackup d = _bank();
    final PresetBackup was = d.copy();
    final List<PresetMeta> m = _metas();

    final Arranged r = arrange(d, m, ArrangeOp.swap, 0, 79);

    expect(r.slots, <int>[0, 79], reason: 'P80 is a slot like the others');
    expect(d.preset(0), was.preset(79));
    expect(d.preset(79), was.preset(0));
    expect(d.eqRecord(0), was.eqRecord(79));
    expect(d.eqRecord(79), was.eqRecord(0));
    expect(m[0].name, 'Sound 79');
    expect(m[79].name, 'Sound 0');
  });

  test('move shifts the presets in between, down or up, losing none', () {
    final PresetBackup was = _bank();

    final PresetBackup down = was.copy();
    final List<PresetMeta> m = _metas();
    arrange(down, m, ArrangeOp.move, 2, 5);
    // P03 now sits at P06; P04..P06 moved up by one.
    expect(
      <int>[for (int i = 0; i < 8; i++) down.volume(i)],
      <int>[
        for (final int i in <int>[0, 1, 3, 4, 5, 2, 6, 7]) was.volume(i),
      ],
    );
    expect(down.preset(5), was.preset(2));
    expect(down.eqRecord(5), was.eqRecord(2));
    expect(
      <String>[for (int i = 0; i < 8; i++) m[i].name],
      <String>[
        for (final int i in <int>[0, 1, 3, 4, 5, 2, 6, 7]) 'Sound $i',
      ],
    );

    final PresetBackup up = was.copy();
    arrange(up, _metas(), ArrangeOp.move, 79, 0);
    expect(up.preset(0), was.preset(79));
    for (int i = 1; i < presetCount; i++) {
      expect(up.preset(i), was.preset(i - 1), reason: 'P${i + 1}');
    }
  });

  test('the same slot, or a slot out of range, changes nothing', () {
    final PresetBackup d = _bank();
    final PresetBackup was = d.copy();
    expect(arrange(d, _metas(), ArrangeOp.swap, 4, 4).slots, isEmpty);
    expect(
      () => arrange(d, _metas(), ArrangeOp.copy, 0, presetCount),
      throwsRangeError,
    );
    expect(() => arrange(d, _metas(), ArrangeOp.copy, -1, 3), throwsRangeError);
    expect(d.presets, was.presets);
    expect(d.eq, was.eq);
  });

  test('an EQ the pedal cannot take stays where it is', () {
    // P01's EQ is stored in a form Save EQ does not take.
    final PresetBackup d = _bank(
      demoBank()..setAll(eqTableAddress + eqHeaderLength, <int>[
        1, 0x80, 3, 0x78, 1, 0xBC, 0x1E, //
      ]),
    );
    final PresetBackup was = d.copy();

    final Arranged r = arrange(d, _metas(), ArrangeOp.swap, 0, 1);

    expect(r.eqCarried, isFalse);
    expect(d.preset(0), was.preset(1));
    expect(d.preset(1), was.preset(0));
    expect(d.eq, was.eq, reason: 'no EQ record moved');

    // A slot that does not involve it still takes its EQ.
    final PresetBackup e = was.copy();
    expect(arrange(e, _metas(), ArrangeOp.copy, 2, 3).eqCarried, isTrue);
    expect(e.eqRecord(3), was.eqRecord(2));
  });

  test('presets read from older clone firmware are view only', () {
    final PresetBackup old = PresetBackup(
      identity: 'x',
      created: DateTime.utc(2026),
      presets: _bank().presets,
      eq: _bank().eq,
      oldLayout: true,
    );
    expect(
      () => arrange(old, _metas(), ArrangeOp.copy, 0, 1),
      throwsStateError,
    );
  });

  testWidgets('Swap with… in the menu exchanges two presets in the draft', (
    WidgetTester tester,
  ) async {
    final PresetWorkspace w = await _open(tester);
    final PresetBackup was = w.draft!.copy();
    w.select(1);
    await tester.pump();

    await tester.tap(find.byTooltip('Preset actions'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Swap with…'));
    await tester.pumpAndSettle();
    expect(find.text('Swap P02 with'), findsOneWidget);

    // The same slot is not offered.
    await tester.enterText(find.byType(TextField), '2');
    await tester.pump();
    expect(find.text('Pick another preset'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Swap'))
          .onPressed,
      isNull,
    );

    await tester.enterText(find.byType(TextField), 'P05');
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Swap'));
    await tester.pumpAndSettle();

    expect(w.draft!.preset(4), was.preset(1));
    expect(w.draft!.preset(1), was.preset(4));
    expect(w.selected, 4);
    expect(w.unsaved, containsAll(<int>[1, 4]));
    expect(find.textContaining('swapped'), findsOneWidget);
    expect(find.textContaining('Nothing is on the pedal'), findsOneWidget);
  });

  testWidgets('Copy to… asks whether the target keeps its details', (
    WidgetTester tester,
  ) async {
    final PresetWorkspace w = await _open(
      tester,
      details: (PresetDetails d) {
        d.metas[0].name = 'Lead';
        d.metas[6].name = 'Rhythm';
      },
    );

    await tester.tap(find.byTooltip('Preset actions'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Copy to…'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '7');
    await tester.pump();
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Copy'));
    await tester.pumpAndSettle();

    expect(w.draft!.preset(6), w.draft!.preset(0));
    expect(w.details.metas[6].name, 'Rhythm');
    expect(w.details.metas[0].name, 'Lead');
  });

  testWidgets('the menu items are off while the pedal is busy or read-only', (
    WidgetTester tester,
  ) async {
    await _open(tester, busy: true);
    await tester.tap(find.byTooltip('Preset actions'));
    await tester.pumpAndSettle();
    for (final String t in <String>['Copy to…', 'Swap with…', 'Move to…']) {
      expect(
        tester
            .widget<MenuItemButton>(find.widgetWithText(MenuItemButton, t))
            .onPressed,
        isNull,
        reason: t,
      );
    }
  });

  testWidgets('dragging a preset onto another moves it there', (
    WidgetTester tester,
  ) async {
    final PresetWorkspace w = await _open(tester);
    final PresetBackup was = w.draft!.copy();

    final TestGesture g = await tester.startGesture(
      tester.getCenter(find.text('P02')),
    );
    await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
    await g.moveTo(tester.getCenter(find.text('P05')));
    await tester.pump();
    await g.up();
    await tester.pumpAndSettle();

    expect(w.draft!.preset(4), was.preset(1));
    expect(w.draft!.preset(1), was.preset(2), reason: 'P03 shifted up');
    expect(w.selected, 4);
    expect(find.textContaining('P02 moved to P05'), findsOneWidget);
  });

  testWidgets('no dragging while the pedal is busy', (
    WidgetTester tester,
  ) async {
    final PresetWorkspace w = await _open(tester, busy: true);
    final PresetBackup was = w.draft!.copy();

    final TestGesture g = await tester.startGesture(
      tester.getCenter(find.text('P02')),
    );
    await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
    await g.moveTo(tester.getCenter(find.text('P05')));
    await g.up();
    await tester.pumpAndSettle();

    expect(w.draft!.presets, was.presets);
  });
}

Future<PresetWorkspace> _open(
  WidgetTester tester, {
  void Function(PresetDetails)? details,
  bool busy = false,
}) async {
  tester.view.physicalSize = const Size(1000, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final PresetWorkspace w = PresetWorkspace()..load(_bank(), 'test');
  details?.call(w.details);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          actions: <Widget>[
            PresetsMenu(
              workspace: w,
              busy: busy,
              canUsePedal: false,
              onRead: () {},
              onOpen: () {},
              onSave: () {},
              onAbout: () {},
            ),
          ],
        ),
        body: PresetsPage(
          workspace: w,
          canUsePedal: false,
          busy: busy,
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
  await tester.pump();
  return w;
}
