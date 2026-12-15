// SPDX-License-Identifier: GPL-3.0-only
//
// An MCP server over stdio (JSON-RPC 2.0, one message per line), for the
// 2025-11-25 revision and the older ones a client may ask for. It offers
// tools (with output schemas, progress and cancellation), tasks to poll the
// slow ones, prompts, the backups as resources, completions and logging.
// What it does not offer is listed in the README, with the reason.

import 'dart:async';
import 'dart:convert';
import 'dart:math';

import '../assistant/tool.dart';
import 'mcp_extras.dart';
import 'pedal_tools.dart';

export 'mcp_extras.dart' show BackupResources, McpError, PedalPrompts;

const List<String> _knownVersions = <String>[
  '2025-11-25',
  '2025-06-18',
  '2025-03-26',
  '2024-11-05',
];

const List<String> _logLevels = <String>[
  'debug',
  'info',
  'notice',
  'warning',
  'error',
  'critical',
  'alert',
  'emergency',
];

const String _relatedTask = 'io.modelcontextprotocol/related-task';

/// Marks a request that gets no reply (the caller cancelled it).
final Map<String, Object?> _noReply = <String, Object?>{};

class _Task {
  _Task(this.id, this.ctx, this.created, this.ttl);
  final String id;
  final ToolContext ctx;
  final DateTime created;
  final int ttl;
  DateTime updated = DateTime.now();
  String status = 'working';
  String message = 'Waiting for the pedal.';
  Map<String, Object?>? result;
  final Completer<void> done = Completer<void>();

  bool get terminal => status != 'working';
}

class McpServer {
  McpServer(
    this.tools, {
    this.prompts,
    this.resources,
    this.version = '0.0.0',
    this.pageSize = 50,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final List<AssistantTool> tools;
  final PedalPrompts? prompts;
  final BackupResources? resources;
  final String version;

  /// Items per page in the lists.
  final int pageSize;
  final DateTime Function() _now;

  void Function(Map<String, Object?>) _send = (Map<String, Object?> _) {};
  final Map<String, ToolContext> _inflight = <String, ToolContext>{};
  final Map<String, _Task> _tasks = <String, _Task>{};
  final Random _rng = Random.secure();

  /// One pedal: tool runs go one after the other.
  Future<void> _pedal = Future<void>.value();
  String _logLevel = 'warning';

  /// Reads messages from [input] until it ends, answering on [output].
  /// Anything still running when the input ends is finished first.
  Future<void> serve(Stream<String> input, void Function(String) output) async {
    _send = (Map<String, Object?> m) => output(jsonEncode(m));
    final List<Future<void>> pending = <Future<void>>[];
    await for (final String line in input) {
      if (line.trim().isNotEmpty) {
        pending.add(_dispatch(line));
      }
    }
    await Future.wait(pending);
    await _pedal;
  }

  Future<void> _dispatch(String line) async {
    final Object? msg;
    try {
      msg = jsonDecode(line);
    } on FormatException {
      _send(_error(null, -32700, 'Parse error'));
      return;
    }
    if (msg is! Map<String, Object?>) {
      _send(_error(null, -32600, 'Invalid Request'));
      return;
    }
    final Object? method = msg['method'];
    if (method is! String) {
      // A response to something this server never sent.
      return;
    }
    final Object? p = msg['params'];
    final Map<String, Object?> params = p is Map<String, Object?>
        ? p
        : <String, Object?>{};
    if (!msg.containsKey('id')) {
      _notification(method, params);
      return;
    }
    final Object? id = msg['id'];
    try {
      final Map<String, Object?> result = await _request(method, params, id);
      if (!identical(result, _noReply)) {
        _send(<String, Object?>{'jsonrpc': '2.0', 'id': id, 'result': result});
      }
    } on McpError catch (e) {
      _send(_error(id, e.code, e.message, e.data));
    } catch (e) {
      _send(_error(id, -32603, 'Internal error: $e'));
    }
  }

  void _notification(String method, Map<String, Object?> params) {
    if (method == 'notifications/cancelled') {
      // Stops a call that is waiting or only reading; one that has begun
      // writing to the pedal finishes (see ToolContext.commit).
      _inflight[jsonEncode(params['requestId'])]?.cancel();
    }
  }

  Future<Map<String, Object?>> _request(
    String method,
    Map<String, Object?> params,
    Object? id,
  ) async {
    switch (method) {
      case 'initialize':
        return _initialize(params);
      case 'ping':
        return <String, Object?>{};
      case 'tools/list':
        return _page('tools', <Object?>[
          for (final AssistantTool t in tools) _describe(t),
        ], params['cursor']);
      case 'tools/call':
        return _callTool(params, id);
      case 'logging/setLevel':
        final Object? level = params['level'];
        if (level is! String || !_logLevels.contains(level)) {
          throw McpError(-32602, 'Unknown log level: $level');
        }
        _logLevel = level;
        return <String, Object?>{};
      case 'tasks/get':
        return _taskJson(_task(params));
      case 'tasks/result':
        return _taskResult(params);
      case 'tasks/list':
        _purge();
        return _page('tasks', <Object?>[
          for (final _Task t in _tasks.values) _taskJson(t),
        ], params['cursor']);
      case 'tasks/cancel':
        return _cancelTask(params);
      case 'completion/complete':
        return _complete(params);
    }
    final PedalPrompts? pr = prompts;
    if (pr != null) {
      if (method == 'prompts/list') {
        return _page('prompts', pr.list(), params['cursor']);
      }
      if (method == 'prompts/get') {
        final Object? args = params['arguments'];
        return pr.get(
          '${params['name']}',
          args is Map<String, Object?> ? args : <String, Object?>{},
        );
      }
    }
    final BackupResources? rs = resources;
    if (rs != null) {
      switch (method) {
        case 'resources/list':
          return _page('resources', rs.list(), params['cursor']);
        case 'resources/templates/list':
          return _page('resourceTemplates', rs.templates(), params['cursor']);
        case 'resources/read':
          return rs.read('${params['uri']}');
      }
    }
    throw McpError(-32601, 'Method not found: $method');
  }

  Map<String, Object?> _initialize(Map<String, Object?> params) {
    final Object? asked = params['protocolVersion'];
    return <String, Object?>{
      'protocolVersion': _knownVersions.contains(asked)
          ? asked
          : _knownVersions.first,
      'capabilities': <String, Object?>{
        'tools': <String, Object?>{'listChanged': false},
        if (prompts != null) 'prompts': <String, Object?>{'listChanged': false},
        if (resources != null)
          'resources': <String, Object?>{
            'subscribe': false,
            'listChanged': true,
          },
        if (prompts != null || resources != null)
          'completions': <String, Object?>{},
        'logging': <String, Object?>{},
        'tasks': <String, Object?>{
          'list': <String, Object?>{},
          'cancel': <String, Object?>{},
          'requests': <String, Object?>{
            'tools': <String, Object?>{'call': <String, Object?>{}},
          },
        },
      },
      'serverInfo': <String, Object?>{
        'name': 'pocket-amp-tools',
        'version': version,
      },
      'instructions':
          'Tools for an M-VAVE / Donner Pocket AMP. Reading is always safe. '
          'Nothing is written to the pedal unless the person started this '
          'server with --write and the restore call has write=true; then '
          'the pedal is saved to a file first. Reading the pedal takes a few '
          'seconds: ask for progress, or call the tool as a task.',
    };
  }

  Map<String, Object?> _describe(AssistantTool t) => <String, Object?>{
    'name': t.name,
    'title': t.annotations.title,
    'description': t.description,
    'inputSchema': t.parameters,
    if (t.outputSchema != null) 'outputSchema': t.outputSchema,
    'annotations': <String, Object?>{
      'title': t.annotations.title,
      'readOnlyHint': t.annotations.readOnly,
      'destructiveHint': t.annotations.destructive,
    },
    if (t.taskSupport != null)
      'execution': <String, Object?>{'taskSupport': t.taskSupport},
  };

  // --- tools --------------------------------------------------------------

  ToolContext _context(Object? progressToken, {void Function(String)? status}) {
    double last = -1;
    return ToolContext(
      onProgress: (double fraction, String message) {
        status?.call(message);
        // Progress must only go up.
        final double now = (fraction * 100).roundToDouble();
        if (progressToken != null && now > last) {
          last = now;
          _send(<String, Object?>{
            'jsonrpc': '2.0',
            'method': 'notifications/progress',
            'params': <String, Object?>{
              'progressToken': progressToken,
              'progress': now,
              'total': 100,
              'message': message,
            },
          });
        }
      },
      onLog: _log,
      onResourcesChanged: () {
        if (resources != null) {
          _send(<String, Object?>{
            'jsonrpc': '2.0',
            'method': 'notifications/resources/list_changed',
          });
        }
      },
    );
  }

  void _log(String level, String message) {
    if (_logLevels.indexOf(level) >= _logLevels.indexOf(_logLevel)) {
      _send(<String, Object?>{
        'jsonrpc': '2.0',
        'method': 'notifications/message',
        'params': <String, Object?>{
          'level': level,
          'logger': 'pocket-amp',
          'data': message,
        },
      });
    }
  }

  Future<Map<String, Object?>> _callTool(
    Map<String, Object?> params,
    Object? id,
  ) async {
    final AssistantTool tool = tools.firstWhere(
      (AssistantTool t) => t.name == params['name'],
      orElse: () => throw McpError(-32602, 'Unknown tool: ${params['name']}'),
    );
    final Object? a = params['arguments'];
    final Map<String, Object?> args = a is Map<String, Object?>
        ? a
        : <String, Object?>{};
    final Object? meta = params['_meta'];
    final Object? token = meta is Map<String, Object?>
        ? meta['progressToken']
        : null;
    final Object? asTask = params['task'];
    final bool task = asTask is Map<String, Object?>;
    final String? support = tool.taskSupport;
    if (task && support == null) {
      throw McpError(
        -32601,
        'The tool "${tool.name}" does not run as a task; call it directly.',
      );
    }
    if (!task && support == 'required') {
      throw McpError(
        -32601,
        'The tool "${tool.name}" must be called as a task.',
      );
    }
    if (task) {
      return <String, Object?>{
        'task': _taskJson(_startTask(tool, args, token, asTask)),
      };
    }
    final String key = jsonEncode(id);
    final ToolContext ctx = _context(token);
    _inflight[key] = ctx;
    try {
      final Map<String, Object?>? r = await _enqueue<Map<String, Object?>?>(
        () => _runTool(tool, args, ctx),
      );
      return r ?? _noReply;
    } finally {
      _inflight.remove(key);
    }
  }

  Future<T> _enqueue<T>(Future<T> Function() job) {
    final Completer<T> c = Completer<T>();
    _pedal = _pedal.then((_) async {
      try {
        c.complete(await job());
      } catch (e, s) {
        c.completeError(e, s);
      }
    });
    return c.future;
  }

  /// The tool's answer as MCP shapes it; null if it was cancelled.
  Future<Map<String, Object?>?> _runTool(
    AssistantTool tool,
    Map<String, Object?> args,
    ToolContext ctx,
  ) async {
    if (ctx.cancelled) {
      return null;
    }
    try {
      final Object? r = await ctx.run(() => tool.run(args));
      return <String, Object?>{
        'content': <Object?>[
          <String, Object?>{'type': 'text', 'text': toolText(r)},
        ],
        // The same answer as data, when the tool says what shape it has.
        if (tool.outputSchema != null && r is Map<String, Object?>)
          'structuredContent': jsonDecode(jsonEncode(r)),
        'isError': false,
      };
    } on ToolCancelled {
      return null;
    } on ToolError catch (e) {
      return _failed(e.message);
    } catch (e) {
      return _failed('The tool failed: $e');
    }
  }

  static Map<String, Object?> _failed(String text) => <String, Object?>{
    'content': <Object?>[
      <String, Object?>{'type': 'text', 'text': text},
    ],
    'isError': true,
  };

  // --- tasks --------------------------------------------------------------

  _Task _startTask(
    AssistantTool tool,
    Map<String, Object?> args,
    Object? token,
    Map<String, Object?> asked,
  ) {
    _purge();
    final Object? t = asked['ttl'];
    final int ttl = t is int ? t.clamp(1000, 86400000) : 3600000;
    late final _Task task;
    final ToolContext ctx = _context(
      token,
      status: (String m) {
        task.message = m;
        task.updated = _now();
      },
    );
    task = _Task(_newId(), ctx, _now(), ttl)..updated = _now();
    _tasks[task.id] = task;
    unawaited(
      _enqueue(() async {
        if (task.terminal) {
          return;
        }
        final Map<String, Object?>? r = await _runTool(tool, args, ctx);
        if (task.terminal) {
          // Cancelled meanwhile: it stays cancelled.
          return;
        }
        if (r == null) {
          _finish(task, 'cancelled', 'Cancelled.');
        } else {
          task.result = r;
          final bool failed = r['isError'] == true;
          _finish(
            task,
            failed ? 'failed' : 'completed',
            failed ? 'The tool reported an error.' : 'Done.',
          );
        }
      }),
    );
    return task;
  }

  void _finish(_Task task, String status, String message) {
    task.status = status;
    task.message = message;
    task.updated = _now();
    if (!task.done.isCompleted) {
      task.done.complete();
    }
    _send(<String, Object?>{
      'jsonrpc': '2.0',
      'method': 'notifications/tasks/status',
      'params': _taskJson(task),
    });
  }

  String _newId() => List<String>.generate(
    16,
    (_) => _rng.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();

  /// Forgets finished tasks past their lifetime.
  void _purge() => _tasks.removeWhere(
    (String _, _Task t) =>
        t.terminal && _now().difference(t.created).inMilliseconds > t.ttl,
  );

  _Task _task(Map<String, Object?> params) {
    _purge();
    final _Task? t = _tasks['${params['taskId']}'];
    if (t == null) {
      throw McpError(-32602, 'Failed to retrieve task: Task not found');
    }
    return t;
  }

  Map<String, Object?> _taskJson(_Task t) => <String, Object?>{
    'taskId': t.id,
    'status': t.status,
    'statusMessage': t.message,
    'createdAt': t.created.toUtc().toIso8601String(),
    'lastUpdatedAt': t.updated.toUtc().toIso8601String(),
    'ttl': t.ttl,
    'pollInterval': 1000,
  };

  Future<Map<String, Object?>> _taskResult(Map<String, Object?> params) async {
    final _Task t = _task(params);
    await t.done.future;
    if (t.status == 'cancelled') {
      throw McpError(-32602, 'The task was cancelled; it has no result.');
    }
    return <String, Object?>{
      ...t.result!,
      '_meta': <String, Object?>{
        _relatedTask: <String, Object?>{'taskId': t.id},
      },
    };
  }

  Map<String, Object?> _cancelTask(Map<String, Object?> params) {
    final _Task t = _task(params);
    if (t.terminal) {
      throw McpError(
        -32602,
        "Cannot cancel task: already in terminal status '${t.status}'",
      );
    }
    // Deliberate: a write that has begun is finished, never cut short.
    if (t.ctx.committed) {
      throw McpError(
        -32602,
        'Cannot cancel task: it is writing to the pedal and will finish, so '
        'the pedal is not left half written.',
      );
    }
    t.ctx.cancel();
    _finish(t, 'cancelled', 'Cancelled by the client.');
    return _taskJson(t);
  }

  // --- lists, completion --------------------------------------------------

  Map<String, Object?> _page(String key, List<Object?> items, Object? cursor) {
    int start = 0;
    if (cursor != null) {
      try {
        start = int.parse(utf8.decode(base64Url.decode('$cursor')));
      } catch (_) {
        throw McpError(-32602, 'Invalid cursor');
      }
      if (cursor is! String || start < 0 || start > items.length) {
        throw McpError(-32602, 'Invalid cursor');
      }
    }
    final int end = min(start + pageSize, items.length);
    return <String, Object?>{
      key: items.sublist(start, end),
      if (end < items.length)
        'nextCursor': base64Url.encode(utf8.encode('$end')),
    };
  }

  Map<String, Object?> _complete(Map<String, Object?> params) {
    final Object? ref = params['ref'];
    final Object? arg = params['argument'];
    if (ref is! Map<String, Object?> || arg is! Map<String, Object?>) {
      throw McpError(-32602, 'completion/complete needs "ref" and "argument"');
    }
    final String name = '${arg['name']}';
    final String value = '${arg['value'] ?? ''}';
    final List<String> values;
    if (ref['type'] == 'ref/prompt' && prompts != null) {
      values = prompts!.complete('${ref['name']}', name, value);
    } else if (ref['type'] == 'ref/resource' && resources != null) {
      values = resources!.complete('${ref['uri']}', name, value);
    } else {
      throw McpError(-32602, 'Cannot complete ${ref['type']}');
    }
    return <String, Object?>{
      'completion': <String, Object?>{
        'values': values.take(100).toList(),
        'total': values.length,
        'hasMore': values.length > 100,
      },
    };
  }

  static Map<String, Object?> _error(
    Object? id,
    int code,
    String message, [
    Object? data,
  ]) => <String, Object?>{
    'jsonrpc': '2.0',
    'id': id,
    'error': <String, Object?>{'code': code, 'message': message, 'data': ?data},
  };
}
