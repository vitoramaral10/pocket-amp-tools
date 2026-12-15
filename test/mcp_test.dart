import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_amp_tools/src/assistant/tool.dart';
import 'package:pocket_amp_tools/src/cli/mcp_server.dart';
import 'package:pocket_amp_tools/src/cli/pedal_tools.dart';

import 'support/fake_pedal.dart';

typedef Json = Map<String, Object?>;

/// A client on the other end of the server's pipes.
class Client {
  Client(this.server) {
    done = server.serve(
      _in.stream,
      (String l) => out.add(jsonDecode(l) as Json),
    );
  }

  final McpServer server;
  final StreamController<String> _in = StreamController<String>();
  final List<Json> out = <Json>[];
  late final Future<void> done;

  void send(Json m) =>
      _in.add(jsonEncode(<String, Object?>{'jsonrpc': '2.0', ...m}));

  void notify(String method, [Json params = const <String, Object?>{}]) =>
      send(<String, Object?>{'method': method, 'params': params});

  Future<void> until(bool Function() cond) async {
    for (int i = 0; i < 5000 && !cond(); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 1));
    }
    expect(cond(), true, reason: 'waited for the server; got $out');
  }

  /// Sends a request and waits for its answer: `result` or `error`.
  Future<Json> ask(
    int id,
    String method, [
    Json params = const <String, Object?>{},
  ]) async {
    send(<String, Object?>{'id': id, 'method': method, 'params': params});
    await until(() => out.any((Json m) => m['id'] == id));
    return out.firstWhere((Json m) => m['id'] == id);
  }

  Json result(Json reply) => reply['result']! as Json;
  int errorCode(Json reply) => (reply['error']! as Json)['code']! as int;

  List<Json> notifications(String method) =>
      out.where((Json m) => m['method'] == method).toList();

  Future<void> close() async {
    await _in.close();
    await done;
  }
}

/// Checks [value] against the small subset of JSON Schema the tools use.
void expectMatches(Object? value, Json schema, [String at = 'result']) {
  switch (schema['type']) {
    case 'object':
      expect(value, isA<Map<String, Object?>>(), reason: at);
      final Json v = value! as Json;
      for (final Object? k
          in (schema['required'] as List<Object?>? ?? <Object?>[])) {
        expect(v.containsKey(k), true, reason: '$at is missing "$k"');
      }
      final Json props = schema['properties'] as Json? ?? <String, Object?>{};
      for (final MapEntry<String, Object?> e in v.entries) {
        if (props[e.key] != null) {
          expectMatches(e.value, props[e.key]! as Json, '$at.${e.key}');
        }
      }
    case 'array':
      expect(value, isA<List<Object?>>(), reason: at);
      for (final Object? x in value! as List<Object?>) {
        expectMatches(x, schema['items']! as Json, '$at[]');
      }
    case 'string':
      expect(value, isA<String>(), reason: at);
    case 'boolean':
      expect(value, isA<bool>(), reason: at);
  }
}

void main() {
  late Directory dir;
  late FakePedal pedal;
  late Uint8List before;
  late Client c;
  DateTime clock = DateTime.utc(2026, 12, 15);

  List<AssistantTool> extra = <AssistantTool>[];

  Client make({bool write = false, int pageSize = 50}) {
    final List<AssistantTool> tools = <AssistantTool>[
      ...pedalTools(pedal, allowWrite: write, backupDir: '${dir.path}/kept'),
      ...extra,
    ];
    return Client(
      McpServer(
        tools,
        prompts: const PedalPrompts(),
        resources: BackupResources('${dir.path}/kept'),
        pageSize: pageSize,
        now: () => clock,
      ),
    );
  }

  setUp(() {
    dir = Directory.systemTemp.createTempSync('pocket_amp_mcp');
    pedal = FakePedal(image: Uint8List(1024), bank: demoBank());
    before = Uint8List.fromList(pedal.bank!);
    clock = DateTime.utc(2026, 12, 15);
    extra = <AssistantTool>[];
    c = make();
  });
  tearDown(() async {
    await c.close();
    dir.deleteSync(recursive: true);
  });

  Json call(
    String name, [
    Json args = const <String, Object?>{},
    Json extraParams = const <String, Object?>{},
  ]) => <String, Object?>{'name': name, 'arguments': args, ...extraParams};

  group('handshake and lists', () {
    test(
      'initialize offers what is implemented, and agrees on a version',
      () async {
        final Json r = c.result(
          await c.ask(1, 'initialize', <String, Object?>{
            'protocolVersion': '2025-06-18',
          }),
        );
        expect(r['protocolVersion'], '2025-06-18');
        final Json caps = r['capabilities']! as Json;
        expect(
          caps.keys,
          containsAll(<String>[
            'tools',
            'prompts',
            'resources',
            'completions',
            'logging',
            'tasks',
          ]),
        );
        expect((caps['tasks']! as Json)['requests'], <String, Object?>{
          'tools': <String, Object?>{'call': <String, Object?>{}},
        });
        final Json newer = c.result(
          await c.ask(2, 'initialize', <String, Object?>{
            'protocolVersion': '2099-01-01',
          }),
        );
        expect(
          newer['protocolVersion'],
          '2025-11-25',
          reason: 'the newest it knows',
        );
      },
    );

    test(
      'notifications get no answer; bad input gets the right error',
      () async {
        c.notify('notifications/initialized');
        c.send(<String, Object?>{
          'id': 1,
          'method': 'tools/call',
          'params': call('nope'),
        });
        c.send(<String, Object?>{
          'id': 2,
          'method': 'resources/subscribe',
          'params': <String, Object?>{},
        });
        await c.until(() => c.out.length == 2);
        expect(c.errorCode(c.out.firstWhere((Json m) => m['id'] == 1)), -32602);
        expect(c.errorCode(c.out.firstWhere((Json m) => m['id'] == 2)), -32601);
        c._in.add('{not json');
        await c.until(() => c.out.any((Json m) => m['id'] == null));
        expect(c.errorCode(c.out.last), -32700);
      },
    );

    test('tools carry output schemas, annotations and task support', () async {
      final List<Object?> list =
          c.result(await c.ask(1, 'tools/list'))['tools']! as List<Object?>;
      final Map<String, Json> byName = <String, Json>{
        for (final Object? t in list)
          (t! as Json)['name']! as String: t as Json,
      };
      expect(byName.keys, <String>[
        'detect',
        'backup',
        'list_presets',
        'get_preset',
        'set_preset',
        'restore',
      ]);
      expect(
        (byName['restore']!['annotations']! as Json)['destructiveHint'],
        true,
      );
      expect((byName['detect']!['annotations']! as Json)['readOnlyHint'], true);
      expect(byName['backup']!['execution'], <String, Object?>{
        'taskSupport': 'optional',
      });
      expect(byName['set_preset']!.containsKey('execution'), false);
      for (final Json t in byName.values) {
        expect(t['outputSchema'], isNotNull, reason: '${t['name']}');
      }
    });

    test(
      'lists are paged with a cursor, and a bad cursor is refused',
      () async {
        await c.close();
        c = make(pageSize: 4);
        final Json first = c.result(await c.ask(1, 'tools/list'));
        expect((first['tools']! as List<Object?>).length, 4);
        final Json second = c.result(
          await c.ask(2, 'tools/list', <String, Object?>{
            'cursor': first['nextCursor'],
          }),
        );
        expect((second['tools']! as List<Object?>).length, 2);
        expect(second.containsKey('nextCursor'), false);
        expect(
          c.errorCode(
            await c.ask(3, 'tools/list', <String, Object?>{'cursor': 'x!'}),
          ),
          -32602,
        );
        expect(
          c.errorCode(
            await c.ask(4, 'tools/list', <String, Object?>{'cursor': 12}),
          ),
          -32602,
        );
      },
    );
  });

  group('tools', () {
    test(
      'every answer comes as text and as data that fits its schema',
      () async {
        final List<Object?> list =
            c.result(await c.ask(1, 'tools/list'))['tools']! as List<Object?>;
        final Map<String, Json> schemas = <String, Json>{
          for (final Object? t in list)
            (t! as Json)['name']! as String:
                (t as Json)['outputSchema']! as Json,
        };
        final String file = '${dir.path}/b.json';
        int id = 10;
        Future<Json> run(String name, Json args) async {
          final Json r = c.result(
            await c.ask(id++, 'tools/call', call(name, args)),
          );
          expect(r['isError'], false, reason: '$name: $r');
          final Json data = r['structuredContent']! as Json;
          expectMatches(data, schemas[name]!, name);
          final String text =
              ((r['content']! as List<Object?>).single! as Json)['text']!
                  as String;
          expect(jsonDecode(text), data, reason: 'the text is the same answer');
          return data;
        }

        await run('detect', <String, Object?>{});
        await run('backup', <String, Object?>{'file': file});
        await run('list_presets', <String, Object?>{'file': file});
        await run('get_preset', <String, Object?>{
          'file': file,
          'preset': 'P02',
        });
        final Json edited = await run('set_preset', <String, Object?>{
          'file': file,
          'preset': 'P02',
          'fields': <String, Object?>{'volume': 33},
        });
        await run('restore', <String, Object?>{'file': edited['saved']});
        expect(pedal.bank, before);
      },
    );

    test(
      'a tool that fails is an isError answer, without structured data',
      () async {
        final Json r = c.result(
          await c.ask(
            1,
            'tools/call',
            call('get_preset', <String, Object?>{'preset': 'P99'}),
          ),
        );
        expect(r['isError'], true);
        expect(r.containsKey('structuredContent'), false);
      },
    );

    test('progress goes to whoever sent a token, and only goes up', () async {
      c.send(<String, Object?>{
        'id': 1,
        'method': 'tools/call',
        'params': call(
          'backup',
          <String, Object?>{'file': '${dir.path}/b.json'},
          <String, Object?>{
            '_meta': <String, Object?>{'progressToken': 'tok'},
          },
        ),
      });
      await c.until(() => c.out.any((Json m) => m['id'] == 1));
      final List<Json> ps = c.notifications('notifications/progress');
      expect(ps.length, greaterThan(2));
      double last = -1;
      for (final Json p in ps) {
        final Json q = p['params']! as Json;
        expect(q['progressToken'], 'tok');
        expect(q['progress']! as num, greaterThan(last));
        expect(q['total'], 100);
        last = (q['progress']! as num).toDouble();
      }
      expect(last, lessThanOrEqualTo(100));
    });

    test('without a token nothing is sent', () async {
      await c.ask(
        1,
        'tools/call',
        call('backup', <String, Object?>{'file': '${dir.path}/b.json'}),
      );
      expect(c.notifications('notifications/progress'), isEmpty);
    });
  });

  group('cancelling a call', () {
    late Completer<void> release;
    late Completer<void> started;
    setUp(() async {
      release = Completer<void>();
      started = Completer<void>();
      extra = <AssistantTool>[
        AssistantTool(
          name: 'slow_read',
          description: 'waits, then checks whether it was cancelled',
          parameters: const <String, Object?>{'type': 'object'},
          annotations: const ToolAnnotations(title: 'Slow', readOnly: true),
          run: (Json a) async {
            started.complete();
            await release.future;
            ToolContext.current.checkCancelled();
            return <String, Object?>{'finished': true};
          },
        ),
        AssistantTool(
          name: 'slow_write',
          description: 'starts something that must finish',
          parameters: const <String, Object?>{'type': 'object'},
          annotations: const ToolAnnotations(title: 'Write', destructive: true),
          run: (Json a) async {
            ToolContext.current.commit();
            started.isCompleted ? null : started.complete();
            await release.future;
            ToolContext.current.checkCancelled();
            return <String, Object?>{'finished': true};
          },
        ),
      ];
      await c.close();
      c = make();
    });

    test(
      'a cancelled call that stops gets no answer, and the next call works',
      () async {
        c.send(<String, Object?>{
          'id': 7,
          'method': 'tools/call',
          'params': call('slow_read'),
        });
        await started.future;
        c.notify('notifications/cancelled', <String, Object?>{'requestId': 7});
        release.complete();
        final Json ping = await c.ask(8, 'ping');
        expect(ping['result'], isNotNull);
        await Future<void>.delayed(const Duration(milliseconds: 20));
        expect(c.out.where((Json m) => m['id'] == 7), isEmpty);
      },
    );

    test('a call waiting behind another is dropped before it starts', () async {
      c.send(<String, Object?>{
        'id': 1,
        'method': 'tools/call',
        'params': call('slow_read'),
      });
      await started.future;
      c.send(<String, Object?>{
        'id': 2,
        'method': 'tools/call',
        'params': call('detect'),
      });
      c.notify('notifications/cancelled', <String, Object?>{'requestId': 2});
      release.complete();
      await c.until(() => c.out.any((Json m) => m['id'] == 1));
      await c.ask(3, 'ping');
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(c.out.where((Json m) => m['id'] == 2), isEmpty);
    });

    test(
      'a call that began writing finishes and answers, whatever is asked',
      () async {
        c.send(<String, Object?>{
          'id': 5,
          'method': 'tools/call',
          'params': call('slow_write'),
        });
        await started.future;
        c.notify('notifications/cancelled', <String, Object?>{'requestId': 5});
        release.complete();
        final Json r = c.result(
          await c
              .ask(6, 'ping')
              .then(
                (_) => c.out.firstWhere(
                  (Json m) => m['id'] == 5,
                  orElse: () => <String, Object?>{},
                ),
              ),
        );
        expect(r['isError'], false);
      },
    );

    test('reading the pedal stops at the next chunk when cancelled', () async {
      await c.close();
      c = make();
      c.send(<String, Object?>{
        'id': 1,
        'method': 'tools/call',
        'params': call('backup', <String, Object?>{
          'file': '${dir.path}/never.json',
        }),
      });
      c.notify('notifications/cancelled', <String, Object?>{'requestId': 1});
      await c.ask(2, 'ping');
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(c.out.where((Json m) => m['id'] == 1), isEmpty);
      expect(File('${dir.path}/never.json').existsSync(), false);
      expect(pedal.bank, before);
    });
  });

  group('tasks', () {
    Future<Json> start(
      int id,
      String name, [
      Json args = const <String, Object?>{},
      Json task = const <String, Object?>{},
    ]) async =>
        c.result(
              await c.ask(id, 'tools/call', <String, Object?>{
                ...call(name, args),
                'task': task,
              }),
            )['task']!
            as Json;

    test(
      'a task is accepted at once, polled, and its result fetched',
      () async {
        final Json t = await start(
          1,
          'backup',
          <String, Object?>{'file': '${dir.path}/b.json'},
          <String, Object?>{'ttl': 60000},
        );
        expect(t['status'], 'working');
        expect(t['ttl'], 60000);
        expect(t['pollInterval'], isA<int>());
        final String id = t['taskId']! as String;

        final Json result = c.result(
          await c.ask(2, 'tasks/result', <String, Object?>{'taskId': id}),
        );
        expect(result['isError'], false);
        expect(
          ((result['_meta']! as Json)['io.modelcontextprotocol/related-task']!
              as Json)['taskId'],
          id,
        );
        expect(File('${dir.path}/b.json').existsSync(), true);

        final Json got = c.result(
          await c.ask(3, 'tasks/get', <String, Object?>{'taskId': id}),
        );
        expect(got['status'], 'completed');
        final List<Object?> listed =
            c.result(await c.ask(4, 'tasks/list'))['tasks']! as List<Object?>;
        expect(listed.map((Object? x) => (x! as Json)['taskId']), contains(id));
        expect(
          c
              .notifications('notifications/tasks/status')
              .map((Json m) => (m['params']! as Json)['status']),
          contains('completed'),
        );
      },
    );

    test('a failing tool makes a failed task whose result says why', () async {
      final Json t = await start(1, 'restore', <String, Object?>{
        'file': '${dir.path}/none.json',
      });
      final Json r = c.result(
        await c.ask(2, 'tasks/result', <String, Object?>{
          'taskId': t['taskId'],
        }),
      );
      expect(r['isError'], true);
      expect(
        c.result(
          await c.ask(3, 'tasks/get', <String, Object?>{'taskId': t['taskId']}),
        )['status'],
        'failed',
      );
    });

    test(
      'a tool that does not take tasks, and an unknown task, are refused',
      () async {
        c.send(<String, Object?>{
          'id': 1,
          'method': 'tools/call',
          'params': <String, Object?>{
            ...call('set_preset'),
            'task': <String, Object?>{},
          },
        });
        await c.until(() => c.out.any((Json m) => m['id'] == 1));
        expect(c.errorCode(c.out.last), -32601);
        expect(
          c.errorCode(
            await c.ask(2, 'tasks/get', <String, Object?>{'taskId': 'nope'}),
          ),
          -32602,
        );
        expect(
          c.errorCode(
            await c.ask(3, 'tasks/result', <String, Object?>{'taskId': 'nope'}),
          ),
          -32602,
        );
        expect(
          c.errorCode(
            await c.ask(4, 'tasks/cancel', <String, Object?>{'taskId': 'nope'}),
          ),
          -32602,
        );
      },
    );

    test('finished tasks are forgotten after their lifetime', () async {
      final Json t = await start(
        1,
        'detect',
        const <String, Object?>{},
        <String, Object?>{'ttl': 1000},
      );
      await c.ask(2, 'tasks/result', <String, Object?>{'taskId': t['taskId']});
      clock = clock.add(const Duration(seconds: 5));
      expect(
        c.errorCode(
          await c.ask(3, 'tasks/get', <String, Object?>{'taskId': t['taskId']}),
        ),
        -32602,
      );
    });

    group('cancelling', () {
      late Completer<void> release;
      late Completer<void> started;
      setUp(() async {
        release = Completer<void>();
        started = Completer<void>();
        extra = <AssistantTool>[
          AssistantTool(
            name: 'slow_read',
            description: 'waits, then checks whether it was cancelled',
            parameters: const <String, Object?>{'type': 'object'},
            annotations: const ToolAnnotations(title: 'Slow', readOnly: true),
            taskSupport: 'optional',
            run: (Json a) async {
              started.complete();
              await release.future;
              ToolContext.current.checkCancelled();
              return <String, Object?>{'finished': true};
            },
          ),
          AssistantTool(
            name: 'slow_write',
            description: 'starts something that must finish',
            parameters: const <String, Object?>{'type': 'object'},
            annotations: const ToolAnnotations(
              title: 'Write',
              destructive: true,
            ),
            taskSupport: 'required',
            run: (Json a) async {
              ToolContext.current.commit();
              started.complete();
              await release.future;
              return <String, Object?>{'finished': true};
            },
          ),
        ];
        await c.close();
        c = make();
      });

      test('a task is cancelled at once, stays cancelled, and cannot be cancelled twice', () async {
        final Json t = await start(1, 'slow_read');
        await started.future;
        final Json r = c.result(
          await c.ask(2, 'tasks/cancel', <String, Object?>{
            'taskId': t['taskId'],
          }),
        );
        expect(r['status'], 'cancelled');
        release.complete();
        await c.ask(3, 'ping');
        await Future<void>.delayed(const Duration(milliseconds: 20));
        expect(
          c.result(
            await c.ask(4, 'tasks/get', <String, Object?>{
              'taskId': t['taskId'],
            }),
          )['status'],
          'cancelled',
        );
        expect(
          c.errorCode(
            await c.ask(5, 'tasks/result', <String, Object?>{
              'taskId': t['taskId'],
            }),
          ),
          -32602,
        );
        expect(
          c.errorCode(
            await c.ask(6, 'tasks/cancel', <String, Object?>{
              'taskId': t['taskId'],
            }),
          ),
          -32602,
        );
      });

      test('a task that is writing to the pedal is not cut short', () async {
        final Json t = await start(1, 'slow_write');
        await started.future;
        final Json e = await c.ask(2, 'tasks/cancel', <String, Object?>{
          'taskId': t['taskId'],
        });
        expect(c.errorCode(e), -32602);
        expect((e['error']! as Json)['message'], contains('finish'));
        release.complete();
        final Json r = c.result(
          await c.ask(3, 'tasks/result', <String, Object?>{
            'taskId': t['taskId'],
          }),
        );
        expect(r['isError'], false);
      });

      test('a tool that must be a task is refused as a plain call', () async {
        expect(
          c.errorCode(await c.ask(1, 'tools/call', call('slow_write'))),
          -32601,
        );
      });
    });
  });

  group('logging', () {
    test(
      'what is found on the ports is sent at the level the client set',
      () async {
        await c.ask(1, 'tools/call', call('detect'));
        expect(
          c.notifications('notifications/message'),
          isEmpty,
          reason: 'warning is the default',
        );
        expect(
          c.errorCode(
            await c.ask(2, 'logging/setLevel', <String, Object?>{
              'level': 'loud',
            }),
          ),
          -32602,
        );
        await c.ask(3, 'logging/setLevel', <String, Object?>{'level': 'info'});
        await c.ask(4, 'tools/call', call('detect'));
        final List<Json> logs = c.notifications('notifications/message');
        expect(logs, isNotEmpty);
        final Json p = logs.first['params']! as Json;
        expect(p['level'], 'info');
        expect(p['logger'], 'pocket-amp');
        expect('${p['data']}', contains('Pocket AMP'));
      },
    );

    test('a write says so at notice level', () async {
      await c.close();
      c = make(write: true);
      final String file = '${dir.path}/b.json';
      await c.ask(
        1,
        'tools/call',
        call('backup', <String, Object?>{'file': file}),
      );
      final Json set =
          (c.result(
                await c.ask(
                  2,
                  'tools/call',
                  call('set_preset', <String, Object?>{
                    'file': file,
                    'preset': 'P05',
                    'fields': <String, Object?>{'volume': 41},
                  }),
                ),
              )['structuredContent']!
              as Json);
      await c.ask(3, 'logging/setLevel', <String, Object?>{'level': 'notice'});
      await c.ask(
        4,
        'tools/call',
        call('restore', <String, Object?>{'file': set['saved'], 'write': true}),
      );
      expect(
        c
            .notifications('notifications/message')
            .map((Json m) => (m['params']! as Json)['data']),
        contains(contains('Writing 1 presets')),
      );
    });
  });

  group('prompts', () {
    test('they are listed with their arguments', () async {
      final List<Object?> ps =
          c.result(await c.ask(1, 'prompts/list'))['prompts']! as List<Object?>;
      final Map<String, Json> byName = <String, Json>{
        for (final Object? p in ps) (p! as Json)['name']! as String: p as Json,
      };
      expect(
        byName.keys,
        containsAll(<String>[
          'back-up-pedal',
          'explain-preset',
          'compare-presets',
          'tone-for-song',
          'safe-restore',
        ]),
      );
      final List<Object?> args =
          byName['tone-for-song']!['arguments']! as List<Object?>;
      expect(args.map((Object? a) => (a! as Json)['name']), <String>[
        'song',
        'preset',
        'file',
      ]);
    });

    test('a prompt is filled in, with the preset written as P05, and carries the safety rules', () async {
      final Json r = c.result(
        await c.ask(1, 'prompts/get', <String, Object?>{
          'name': 'tone-for-song',
          'arguments': <String, Object?>{
            'song': 'Crazy Train',
            'preset': 'p5',
            'file': 'b.json',
          },
        }),
      );
      final Json msg = (r['messages']! as List<Object?>).single! as Json;
      expect(msg['role'], 'user');
      final String text = (msg['content']! as Json)['text']! as String;
      expect(text, contains('Crazy Train'));
      expect(text, contains('P05'));
      expect(text, contains('--write'));
      expect(text, contains('never touches the pedal'));
    });

    test(
      'a missing or wrong argument, and an unknown prompt, are refused',
      () async {
        expect(
          c.errorCode(
            await c.ask(1, 'prompts/get', <String, Object?>{
              'name': 'safe-restore',
            }),
          ),
          -32602,
        );
        expect(
          c.errorCode(
            await c.ask(2, 'prompts/get', <String, Object?>{
              'name': 'explain-preset',
              'arguments': <String, Object?>{'preset': 'P99'},
            }),
          ),
          -32602,
        );
        expect(
          c.errorCode(
            await c.ask(3, 'prompts/get', <String, Object?>{'name': 'nope'}),
          ),
          -32602,
        );
      },
    );

    test('presets are completed as the person types', () async {
      Future<Json> complete(String v) async =>
          c.result(
                await c.ask(
                  100 + v.length,
                  'completion/complete',
                  <String, Object?>{
                    'ref': <String, Object?>{
                      'type': 'ref/prompt',
                      'name': 'explain-preset',
                    },
                    'argument': <String, Object?>{'name': 'preset', 'value': v},
                  },
                ),
              )['completion']!
              as Json;
      final Json p1 = await complete('p1');
      expect(p1['values'], <String>[
        'P10',
        'P11',
        'P12',
        'P13',
        'P14',
        'P15',
        'P16',
        'P17',
        'P18',
        'P19',
      ]);
      expect(p1['hasMore'], false);
      expect((await complete(''))['total'], 80);
      expect(((await complete(''))['values']! as List<Object?>).length, 80);
    });
  });

  group('resources', () {
    late String file;
    setUp(() async {
      file = '${dir.path}/kept/pocket-amp-test.json';
      await c.ask(
        1,
        'tools/call',
        call('backup', <String, Object?>{'file': file}),
      );
    });

    test('a backup shows up, and reading it gives the file', () async {
      final List<Object?> rs =
          c.result(await c.ask(2, 'resources/list'))['resources']!
              as List<Object?>;
      expect(rs, hasLength(1));
      final Json r = rs.single! as Json;
      expect(r['name'], 'pocket-amp-test.json');
      expect(r['mimeType'], 'application/json');
      final Json read = c.result(
        await c.ask(3, 'resources/read', <String, Object?>{'uri': r['uri']}),
      );
      final Json content = (read['contents']! as List<Object?>).single! as Json;
      expect(content['uri'], r['uri']);
      expect(content['text'], File(file).readAsStringSync());
    });

    test('saving a backup tells the client the list changed', () async {
      expect(
        c.notifications('notifications/resources/list_changed'),
        isNotEmpty,
      );
    });

    test('one preset can be read through the template', () async {
      final Json t = c.result(await c.ask(2, 'resources/templates/list'));
      expect(
        (t['resourceTemplates']! as List<Object?>).map(
          (Object? x) => (x! as Json)['uriTemplate'],
        ),
        <String>[
          'pocketamp://backup/{name}',
          'pocketamp://preset/{name}/{preset}',
        ],
      );
      final Json read = c.result(
        await c.ask(3, 'resources/read', <String, Object?>{
          'uri': 'pocketamp://preset/pocket-amp-test.json/P03',
        }),
      );
      final Json p = jsonDecode(
        ((read['contents']! as List<Object?>).single! as Json)['text']!
            as String,
      ) as Json;
      expect(p['preset'], 'P03');
    });

    test('nothing outside the backup folder can be read', () async {
      File('${dir.path}/secret.json').writeAsStringSync('{}');
      const List<String> uris = <String>[
        'pocketamp://backup/..%2Fsecret.json',
        'pocketamp://backup/%2E%2E%2Fsecret.json',
        'pocketamp://backup/missing.json',
        'pocketamp://backup/pocket-amp-test.txt',
        'pocketamp://backup/.hidden.json',
        'file:///etc/passwd',
      ];
      for (final String uri in uris) {
        final Json e = await c.ask(
          50 + uris.indexOf(uri),
          'resources/read',
          <String, Object?>{'uri': uri},
        );
        expect(c.errorCode(e), -32002, reason: uri);
        expect(((e['error']! as Json)['data']! as Json)['uri'], uri);
      }
      expect(
        c.errorCode(
          await c.ask(9, 'resources/read', <String, Object?>{
            'uri': 'pocketamp://preset/pocket-amp-test.json/P99',
          }),
        ),
        -32602,
      );
    });

    test('names and presets are completed in a template', () async {
      Future<List<Object?>> complete(
        String template,
        String arg,
        String value,
        int id,
      ) async =>
          (c.result(
                    await c.ask(id, 'completion/complete', <String, Object?>{
                      'ref': <String, Object?>{
                        'type': 'ref/resource',
                        'uri': template,
                      },
                      'argument': <String, Object?>{
                        'name': arg,
                        'value': value,
                      },
                    }),
                  )['completion']!
                  as Json)['values']!
              as List<Object?>;
      expect(
        await complete('pocketamp://backup/{name}', 'name', 'pocket', 20),
        <String>['pocket-amp-test.json'],
      );
      expect(
        await complete('pocketamp://backup/{name}', 'name', 'zzz', 21),
        isEmpty,
      );
      expect(
        await complete(
          'pocketamp://preset/{name}/{preset}',
          'preset',
          'P8',
          22,
        ),
        <String>['P80'],
      );
    });
  });
}
