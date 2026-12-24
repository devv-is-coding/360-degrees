import 'dart:convert';

import 'package:flutter/foundation.dart';

/// What the assistant may answer from (docs/API.md, `GET assistant/context`): only what the
/// agency publishes, nothing about the customer.
@immutable
class AssistantFacts {
  const AssistantFacts({required this.model, required this.instructions});

  /// Everything but `instructions` and `model` goes to the model as it came, so a fact added to the API
  /// reaches it without a new version of the app.
  factory AssistantFacts.fromJson(Map<String, Object?> json) {
    final facts = {...json}
      ..remove('instructions')
      ..remove('model');
    return AssistantFacts(
      model: json['model']! as String,
      instructions:
          '${json['instructions']! as String}\n\n'
          'Answer in the language of the question, in a few short sentences of plain text '
          'without Markdown.\n\n'
          'The facts, as JSON:\n${jsonEncode(facts)}',
    );
  }

  /// The name of the model to ask. The agency's platform changes it when Google retires one, so
  /// the app names none itself.
  final String model;

  /// The model's system instruction, facts included.
  final String instructions;
}
