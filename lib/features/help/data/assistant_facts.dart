import 'dart:convert';

import 'package:flutter/foundation.dart';

/// What the assistant may answer from (docs/API.md, `GET assistant/context`): only what the
/// agency publishes, nothing about the customer.
@immutable
class AssistantFacts {
  const AssistantFacts(this.instructions);

  /// Everything but `instructions` goes to the model as it came, so a fact added to the API
  /// reaches it without a new version of the app.
  factory AssistantFacts.fromJson(Map<String, Object?> json) {
    final facts = {...json}..remove('instructions');
    return AssistantFacts(
      '${json['instructions']! as String}\n\n'
      'Answer in the language of the question, in a few short sentences of plain text '
      'without Markdown.\n\n'
      'The facts, as JSON:\n${jsonEncode(facts)}',
    );
  }

  /// The model's system instruction, facts included.
  final String instructions;
}
