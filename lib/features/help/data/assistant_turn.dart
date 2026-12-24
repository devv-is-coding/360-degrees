import 'package:dgte_degrees/features/help/data/assistant_failure.dart';
import 'package:flutter/foundation.dart';

/// A question to the assistant and as much of its [answer] as has come.
@immutable
class AssistantTurn {
  const AssistantTurn({
    required this.question,
    this.answer = '',
    this.isAnswering = false,
    this.problem,
  });

  final String question;
  final String answer;
  final bool isAnswering;

  /// Why there is no whole answer; null when there is, or while it comes.
  final AssistantProblem? problem;

  bool get isAnswered => !isAnswering && problem == null;

  AssistantTurn withAnswer(String answer, {required bool isAnswering}) =>
      AssistantTurn(
        question: question,
        answer: answer,
        isAnswering: isAnswering,
      );

  AssistantTurn withProblem(AssistantProblem problem) =>
      AssistantTurn(question: question, answer: answer, problem: problem);
}
