// SPDX-License-Identifier: GPL-3.0-only
//
// What a tool is, free of Flutter: the in-app assistant, the MCP server and
// the command line all run the same kind of tool.

import 'dart:async';

/// What a tool does to the world, as MCP's tool annotations say it: the
/// agent asks before a destructive one, and the panel shows each kind.
class ToolAnnotations {
  const ToolAnnotations({
    required this.title,
    this.readOnly = false,
    this.destructive = false,
  });

  /// Short, for the panel ("Send to slot").
  final String title;

  /// Only looks: never changes the editor or the pedal.
  final bool readOnly;

  /// Writes the pedal's flash and cannot be undone from the app.
  final bool destructive;
}

/// A tool the model may call.
class AssistantTool {
  const AssistantTool({
    required this.name,
    required this.description,
    required this.parameters,
    required this.annotations,
    required this.run,
    this.describe,
    this.outputSchema,
    this.taskSupport,
  });

  final String name;
  final String description;

  /// JSON Schema of the arguments object.
  final Map<String, Object?> parameters;
  final ToolAnnotations annotations;

  /// Returns what the model reads back, encoded as JSON. Throws
  /// [ToolError] for an answer the model should see as an error.
  final Future<Object?> Function(Map<String, Object?> args) run;

  /// One line for the panel and the confirmation, from the arguments.
  final String Function(Map<String, Object?> args)? describe;

  /// JSON Schema of the object [run] returns, for callers that read it as
  /// data (MCP's `outputSchema`). Null when the answer is free text.
  final Map<String, Object?>? outputSchema;

  /// MCP's `execution.taskSupport` ("optional" or "required"): the tool may
  /// run as a task the caller polls, because it takes seconds. Null: not.
  final String? taskSupport;

  Map<String, Object?> toJson() => <String, Object?>{
    'type': 'function',
    'function': <String, Object?>{
      'name': name,
      'description': description,
      'parameters': parameters,
    },
  };
}

/// Thrown by a tool that stopped because its caller cancelled the call.
class ToolCancelled implements Exception {
  const ToolCancelled();
}

/// What a caller can ask of a running tool: report how far it got, and stop
/// it. Reached from inside a tool through [ToolContext.current], so a tool
/// that does not care needs no change.
class ToolContext {
  ToolContext({this.onProgress, this.onLog, this.onResourcesChanged});

  static const Object _key = #pocketAmpToolContext;

  /// The context of the call being run; one that reports nothing and is
  /// never cancelled outside a call.
  static ToolContext get current {
    final Object? c = Zone.current[_key];
    return c is ToolContext ? c : ToolContext();
  }

  /// Runs [body] with this as the [current] context.
  Future<T> run<T>(Future<T> Function() body) =>
      runZoned(body, zoneValues: <Object, Object>{_key: this});

  /// Called with how far the call got (0..1) and what it is doing.
  final void Function(double fraction, String message)? onProgress;

  /// Called with a level (MCP's: debug, info, notice, warning, error, ...)
  /// and a line.
  final void Function(String level, String message)? onLog;

  /// Called when a tool saved a file the caller may list as a resource.
  final void Function()? onResourcesChanged;

  bool _cancelled = false;
  bool _committed = false;

  bool get cancelled => _cancelled;

  /// True once the tool started something that must run to its end, such
  /// as a write to the pedal. A cancel after that is refused, so the pedal
  /// is never left half written.
  bool get committed => _committed;

  void commit() => _committed = true;

  /// Asks the tool to stop, unless it is [committed].
  void cancel() {
    if (!_committed) {
      _cancelled = true;
    }
  }

  /// Throws [ToolCancelled] if the caller gave up. Call it only where
  /// stopping leaves nothing half done: never between writes to the pedal.
  void checkCancelled() {
    if (_cancelled) {
      throw const ToolCancelled();
    }
  }

  void progress(double fraction, String message) =>
      onProgress?.call(fraction.clamp(0.0, 1.0), message);

  void log(String level, String message) => onLog?.call(level, message);

  void resourcesChanged() => onResourcesChanged?.call();

  /// A callback for a step that reports 0..1, mapped onto [from]..[to] of
  /// the whole call. With [cancellable] it also stops the step when the
  /// caller cancelled.
  void Function(double) step(
    double from,
    double to,
    String message, {
    bool cancellable = false,
  }) => (double f) {
    if (cancellable) {
      checkCancelled();
    }
    progress(from + (to - from) * f, message);
  };
}

/// A refusal the model reads as the tool's answer, to correct its call.
class ToolError implements Exception {
  const ToolError(this.message);
  final String message;
  @override
  String toString() => message;
}
