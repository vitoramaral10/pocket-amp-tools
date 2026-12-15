// SPDX-License-Identifier: GPL-3.0-only
//
// What a tool is, free of Flutter: the in-app assistant, the MCP server and
// the command line all run the same kind of tool.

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

  Map<String, Object?> toJson() => <String, Object?>{
    'type': 'function',
    'function': <String, Object?>{
      'name': name,
      'description': description,
      'parameters': parameters,
    },
  };
}

/// A refusal the model reads as the tool's answer, to correct its call.
class ToolError implements Exception {
  const ToolError(this.message);
  final String message;
  @override
  String toString() => message;
}
