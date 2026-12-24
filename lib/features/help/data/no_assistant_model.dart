import 'package:dgte_degrees/features/help/data/assistant_failure.dart';
import 'package:dgte_degrees/features/help/data/assistant_model.dart';
import 'package:dgte_degrees/features/help/data/assistant_turn.dart';

/// The [AssistantModel] of a build without one, such as the web landing page.
class NoAssistantModel implements AssistantModel {
  const NoAssistantModel();

  @override
  Stream<String> answer({
    required String model,
    required String instructions,
    required List<AssistantTurn> history,
    required String question,
  }) => Stream.error(
    const AssistantFailure(
      AssistantProblem.unavailable,
      'No assistant in this build',
    ),
  );
}
