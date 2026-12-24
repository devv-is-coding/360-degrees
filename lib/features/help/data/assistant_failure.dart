import 'package:flutter/foundation.dart';

/// Why the assistant did not answer, in what the customer can do about it.
enum AssistantProblem {
  offline,

  /// Out of free answers, or asked too often: later works again.
  busy,

  /// The model will not answer this one.
  refused,

  /// Anything else, such as the assistant not switched on.
  unavailable,
}

/// Thrown by an [AssistantModel](assistant_model.dart). [detail] is for logs only.
@immutable
class AssistantFailure implements Exception {
  const AssistantFailure(this.problem, [this.detail]);

  final AssistantProblem problem;
  final String? detail;

  @override
  String toString() => 'AssistantFailure(${problem.name}): $detail';
}
