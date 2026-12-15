// SPDX-License-Identifier: GPL-3.0-only
//
// A minimal MCP server over stdio (JSON-RPC 2.0, one message per line):
// initialize, ping, tools/list and tools/call, which is all tools need.

import 'dart:async';
import 'dart:convert';

import '../assistant/tool.dart';
import 'pedal_tools.dart';

const List<String> _knownVersions = <String>[
  '2025-11-25',
  '2025-06-18',
  '2025-03-26',
  '2024-11-05',
];

class McpServer {
  McpServer(this.tools, {this.version = '0.0.0'});

  final List<AssistantTool> tools;
  final String version;

  /// Reads messages from [input] until it ends, answering on [output].
  /// Calls run one at a time: there is one pedal.
  Future<void> serve(Stream<String> input, void Function(String) output) async {
    Future<void> queue = Future<void>.value();
    await for (final String line in input) {
      if (line.trim().isEmpty) {
        continue;
      }
      queue = queue.then((_) async {
        final Object? reply = await handleLine(line);
        if (reply != null) {
          output(jsonEncode(reply));
        }
      });
    }
    await queue;
  }

  /// The answer to one message, or null for a notification.
  Future<Map<String, Object?>?> handleLine(String line) async {
    final Object? msg;
    try {
      msg = jsonDecode(line);
    } on FormatException {
      return _error(null, -32700, 'Parse error');
    }
    if (msg is! Map<String, Object?>) {
      return _error(null, -32600, 'Invalid Request');
    }
    final Object? id = msg['id'];
    final Object? method = msg['method'];
    if (method is! String) {
      // A response to something we never sent.
      return null;
    }
    if (!msg.containsKey('id')) {
      return null;
    }
    final Object? p = msg['params'];
    final Map<String, Object?> params = p is Map<String, Object?>
        ? p
        : <String, Object?>{};
    switch (method) {
      case 'initialize':
        final Object? asked = params['protocolVersion'];
        return _ok(id, <String, Object?>{
          'protocolVersion': _knownVersions.contains(asked)
              ? asked
              : _knownVersions.first,
          'capabilities': <String, Object?>{
            'tools': <String, Object?>{'listChanged': false},
          },
          'serverInfo': <String, Object?>{
            'name': 'pocket-amp-tools',
            'version': version,
          },
          'instructions':
              'Tools for an M-VAVE / Donner Pocket AMP. Reading is always '
              'safe. Nothing is written to the pedal unless the person '
              'started this server with --write and the restore call has '
              'write=true; then the pedal is saved to a file first.',
        });
      case 'ping':
        return _ok(id, <String, Object?>{});
      case 'tools/list':
        return _ok(id, <String, Object?>{
          'tools': <Object?>[for (final AssistantTool t in tools) _describe(t)],
        });
      case 'tools/call':
        return _call(id, params);
    }
    return _error(id, -32601, 'Method not found: $method');
  }

  Map<String, Object?> _describe(AssistantTool t) => <String, Object?>{
    'name': t.name,
    'title': t.annotations.title,
    'description': t.description,
    'inputSchema': t.parameters,
    'annotations': <String, Object?>{
      'title': t.annotations.title,
      'readOnlyHint': t.annotations.readOnly,
      'destructiveHint': t.annotations.destructive,
    },
  };

  Future<Map<String, Object?>> _call(
    Object? id,
    Map<String, Object?> params,
  ) async {
    AssistantTool? tool;
    for (final AssistantTool t in tools) {
      if (t.name == params['name']) {
        tool = t;
      }
    }
    if (tool == null) {
      return _error(id, -32602, 'Unknown tool: ${params['name']}');
    }
    final Object? args = params['arguments'];
    String text;
    bool failed = false;
    try {
      text = toolText(
        await tool.run(
          args is Map<String, Object?> ? args : <String, Object?>{},
        ),
      );
    } on ToolError catch (e) {
      text = e.message;
      failed = true;
    } catch (e) {
      text = 'The tool failed: $e';
      failed = true;
    }
    return _ok(id, <String, Object?>{
      'content': <Object?>[
        <String, Object?>{'type': 'text', 'text': text},
      ],
      'isError': failed,
    });
  }

  static Map<String, Object?> _ok(Object? id, Object? result) =>
      <String, Object?>{'jsonrpc': '2.0', 'id': id, 'result': result};

  static Map<String, Object?> _error(Object? id, int code, String message) =>
      <String, Object?>{
        'jsonrpc': '2.0',
        'id': id,
        'error': <String, Object?>{'code': code, 'message': message},
      };
}
