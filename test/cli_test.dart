import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_amp_tools/src/assistant/tool.dart';
import 'package:pocket_amp_tools/src/cli/cli.dart';
import 'package:pocket_amp_tools/src/cli/mcp_server.dart';
import 'package:pocket_amp_tools/src/cli/pedal_tools.dart';
import 'package:pocket_amp_tools/src/midi/midi_backend.dart';
import 'package:pocket_amp_tools/src/presets/mefcs.dart';
import 'package:pocket_amp_tools/src/presets/preset_backup.dart';

import 'support/fake_pedal.dart';

class _NoPorts implements MidiBackend {
  @override
  Future<List<MidiPortRef>> listPorts() async => const <MidiPortRef>[];
  @override
  Future<MidiConnection> open(MidiPortRef port) => throw StateError('no port');
}

AssistantTool tool(List<AssistantTool> all, String name) =>
    all.firstWhere((AssistantTool t) => t.name == name);

void main() {
  late Directory dir;
  late FakePedal pedal;
  late Uint8List before;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('pocket_amp_cli');
    pedal = FakePedal(image: Uint8List(1024), bank: demoBank());
    before = Uint8List.fromList(pedal.bank!);
  });
  tearDown(() => dir.deleteSync(recursive: true));

  List<AssistantTool> tools({bool write = false}) =>
      pedalTools(pedal, allowWrite: write, backupDir: '${dir.path}/kept');

  Future<Map<String, Object?>> run(
    List<AssistantTool> t,
    String name, [
    Map<String, Object?> args = const <String, Object?>{},
  ]) async => (await tool(t, name).run(args))! as Map<String, Object?>;

  test('detect says what is on the port', () async {
    final Map<String, Object?> r = await run(tools(), 'detect');
    expect(r['identity'], 'Pocket AMP_103');
    expect(r['inUpdateMode'], false);
  });

  test('detect with nothing plugged in says so instead of crashing', () async {
    await expectLater(
      tool(pedalTools(_NoPorts()), 'detect').run(<String, Object?>{}),
      throwsA(isA<ToolError>()),
    );
  });

  test(
    'backup saves a file that list and get read without the pedal',
    () async {
      final String file = '${dir.path}/b.json';
      final List<AssistantTool> t = tools();
      await run(t, 'backup', <String, Object?>{'file': file});
      final PresetBackup b = PresetBackup.fromJson(
        File(file).readAsStringSync(),
      );
      expect(b.presets.length, presetCount * presetSize);

      final Map<String, Object?> all = await run(
        t,
        'list_presets',
        <String, Object?>{'file': file},
      );
      expect((all['presets']! as List<Object?>).length, presetCount);

      final Map<String, Object?> p3 = await run(
        t,
        'get_preset',
        <String, Object?>{'file': file, 'preset': 'p3'},
      );
      expect(p3['preset'], 'P03');
      expect(p3['chain'], b.presetFields(2)['chain']);
    },
  );

  test('a preset that does not exist is refused with its range', () async {
    await expectLater(
      tool(tools(), 'get_preset').run(<String, Object?>{'preset': 'P81'}),
      throwsA(
        isA<ToolError>().having(
          (ToolError e) => e.message,
          'm',
          contains('P01'),
        ),
      ),
    );
  });

  test('set_preset edits a copy of the file and never the pedal', () async {
    final String file = '${dir.path}/b.json';
    final List<AssistantTool> t = tools();
    await run(t, 'backup', <String, Object?>{'file': file});
    final String original = File(file).readAsStringSync();
    final PresetBackup b = PresetBackup.fromJson(original);
    final int volume = b.volume(4);

    final Map<String, Object?> r = await run(t, 'set_preset', <String, Object?>{
      'file': file,
      'preset': 'P05',
      'fields': <String, Object?>{'volume': volume == 40 ? 41 : 40},
    });
    final PresetBackup edited = PresetBackup.fromJson(
      File('${r['saved']}').readAsStringSync(),
    );
    expect(edited.volume(4), isNot(volume));
    expect(edited.preset(5), b.preset(5), reason: 'other presets untouched');
    expect(File(file).readAsStringSync(), original, reason: 'original kept');
    expect(pedal.bank, before, reason: 'the pedal was not written');
  });

  test('set_preset refuses a value the pedal cannot take', () async {
    final String file = '${dir.path}/b.json';
    final List<AssistantTool> t = tools();
    await run(t, 'backup', <String, Object?>{'file': file});
    await expectLater(
      tool(t, 'set_preset').run(<String, Object?>{
        'file': file,
        'preset': 'P05',
        'fields': <String, Object?>{
          'chain': <int>[0, 0, 0, 0, 0, 0],
        },
      }),
      throwsA(isA<ToolError>()),
    );
  });

  group('restore', () {
    late String edited;
    setUp(() async {
      final List<AssistantTool> t = tools();
      final String file = '${dir.path}/b.json';
      await run(t, 'backup', <String, Object?>{'file': file});
      final PresetBackup b = PresetBackup.fromJson(
        File(file).readAsStringSync(),
      );
      final Map<String, Object?> r = await run(
        t,
        'set_preset',
        <String, Object?>{
          'file': file,
          'preset': 'P05',
          'fields': <String, Object?>{'volume': b.volume(4) == 40 ? 41 : 40},
        },
      );
      edited = '${r['saved']}';
    });

    test('previews by default and writes nothing', () async {
      final Map<String, Object?> r = await run(
        tools(),
        'restore',
        <String, Object?>{'file': edited},
      );
      expect(r['written'], false);
      expect('${r['wouldChange']}', contains('P05'));
      expect(pedal.bank, before);
    });

    test(
      'write=true is refused unless the program was started with --write',
      () async {
        await expectLater(
          tool(
            tools(),
            'restore',
          ).run(<String, Object?>{'file': edited, 'write': true}),
          throwsA(isA<ToolError>()),
        );
        expect(pedal.bank, before);
        expect(Directory('${dir.path}/kept').existsSync(), false);
      },
    );

    test(
      'with --write it saves the pedal first and changes only that preset',
      () async {
        final Map<String, Object?> r = await run(
          tools(write: true),
          'restore',
          <String, Object?>{'file': edited, 'write': true},
        );
        expect(r['written'], true);
        final PresetBackup kept = PresetBackup.fromJson(
          File('${r['previousPresetsSavedTo']}').readAsStringSync(),
        );
        expect(kept.presets, before.sublist(0, eqTableAddress));
        final PresetBackup want = PresetBackup.fromJson(
          File(edited).readAsStringSync(),
        );
        expect(
          pedal.bank!.sublist(4 * presetSize, 5 * presetSize),
          want.preset(4),
        );
        expect(
          pedal.bank!.sublist(0, 4 * presetSize),
          before.sublist(0, 4 * presetSize),
        );
        expect(
          pedal.bank!.sublist(5 * presetSize),
          before.sublist(5 * presetSize),
        );
      },
    );
  });

  group('MCP', () {
    Future<List<Map<String, Object?>>> talk(List<Object> messages) async {
      final List<String> out = <String>[];
      await McpServer(tools()).serve(
        Stream<String>.fromIterable(<String>[
          for (final Object m in messages) m is String ? m : jsonEncode(m),
        ]),
        out.add,
      );
      return <Map<String, Object?>>[
        for (final String l in out) jsonDecode(l) as Map<String, Object?>,
      ];
    }

    test(
      'initialize, tools/list and a call; notifications get no answer',
      () async {
        final List<Map<String, Object?>> r = await talk(<Object>[
          <String, Object?>{
            'jsonrpc': '2.0',
            'id': 1,
            'method': 'initialize',
            'params': <String, Object?>{'protocolVersion': '2025-06-18'},
          },
          <String, Object?>{
            'jsonrpc': '2.0',
            'method': 'notifications/initialized',
          },
          <String, Object?>{'jsonrpc': '2.0', 'id': 2, 'method': 'tools/list'},
          <String, Object?>{
            'jsonrpc': '2.0',
            'id': 3,
            'method': 'tools/call',
            'params': <String, Object?>{
              'name': 'detect',
              'arguments': <String, Object?>{},
            },
          },
        ]);
        expect(r.map((Map<String, Object?> m) => m['id']), <Object?>[1, 2, 3]);
        expect(
          (r[0]['result']! as Map<String, Object?>)['protocolVersion'],
          '2025-06-18',
        );
        final List<Object?> listed =
            (r[1]['result']! as Map<String, Object?>)['tools']!
                as List<Object?>;
        final Map<String, Object?> restore = listed
            .cast<Map<String, Object?>>()
            .firstWhere((Map<String, Object?> t) => t['name'] == 'restore');
        expect(
          (restore['annotations']! as Map<String, Object?>)['destructiveHint'],
          true,
        );
        final Map<String, Object?> called =
            r[2]['result']! as Map<String, Object?>;
        expect(called['isError'], false);
        expect(jsonEncode(called['content']), contains('Pocket AMP_103'));
      },
    );

    test(
      'a failing tool is an isError result; bad input is a JSON-RPC error',
      () async {
        final List<Map<String, Object?>> r = await talk(<Object>[
          <String, Object?>{
            'jsonrpc': '2.0',
            'id': 1,
            'method': 'tools/call',
            'params': <String, Object?>{
              'name': 'restore',
              'arguments': <String, Object?>{
                'file': '${dir.path}/none.json',
                'write': true,
              },
            },
          },
          <String, Object?>{
            'jsonrpc': '2.0',
            'id': 2,
            'method': 'tools/call',
            'params': <String, Object?>{'name': 'nope'},
          },
          '{not json',
          <String, Object?>{
            'jsonrpc': '2.0',
            'id': 4,
            'method': 'resources/list',
          },
        ]);
        expect((r[0]['result']! as Map<String, Object?>)['isError'], true);
        expect((r[1]['error']! as Map<String, Object?>)['code'], -32602);
        expect((r[2]['error']! as Map<String, Object?>)['code'], -32700);
        expect((r[3]['error']! as Map<String, Object?>)['code'], -32601);
      },
    );
  });

  test(
    'the command line maps commands to the tools and exits with a code',
    () async {
      final List<String> said = <String>[];
      final List<String> warned = <String>[];
      Future<int> cli(List<String> a) => runCli(
        a,
        () => pedal,
        out: said.add,
        err: warned.add,
        stdinLines: const Stream<String>.empty(),
      );
      expect(await cli(<String>[]), 64);
      expect(await cli(<String>['help']), 0);
      said.clear();
      expect(await cli(<String>['detect']), 0);
      expect(said.single, contains('Pocket AMP_103'));
      expect(await cli(<String>['restore']), 64);
      expect(await cli(<String>['restore', '${dir.path}/none.json']), 1);
      expect(warned.last, contains('none.json'));
      expect(await cli(<String>['mcp']), 0);
    },
  );

  test(
    'the command line reaches no Flutter code, so it runs under plain dart',
    () {
      final Set<String> seen = <String>{};
      final List<String> offenders = <String>[];
      void walk(String path) {
        if (!seen.add(path)) {
          return;
        }
        final RegExp imp = RegExp(
          "^(?:import|export) '([^']+)'",
          multiLine: true,
        );
        for (final RegExpMatch m in imp.allMatches(
          File(path).readAsStringSync(),
        )) {
          final String target = m[1]!;
          if (target.startsWith('dart:ui') ||
              target.startsWith('package:flutter') ||
              target.startsWith('package:path_provider') ||
              target.startsWith('package:sentry')) {
            offenders.add('$path imports $target');
          } else if (target.startsWith('package:pocket_amp_tools/')) {
            walk('lib/${target.substring('package:pocket_amp_tools/'.length)}');
          } else if (!target.contains(':')) {
            walk(File(path).parent.uri.resolve(target).toFilePath());
          }
        }
      }

      walk('bin/pocket_amp.dart');
      expect(offenders, isEmpty);
      expect(seen.length, greaterThan(20), reason: 'the walk found the code');
    },
  );
}
