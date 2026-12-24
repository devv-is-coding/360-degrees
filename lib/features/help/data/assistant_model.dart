import 'package:dgte_degrees/features/help/data/assistant_failure.dart';
import 'package:dgte_degrees/features/help/data/assistant_turn.dart';

/// The AI model behind the assistant. It is given the agency's facts and what was typed, never
/// who is asking.
abstract interface class AssistantModel {
  /// The answer of [model] to [question], piece by piece as it is written, after the answered
  /// [history], following [instructions]. Fails only with an [AssistantFailure].
  Stream<String> answer({
    required String model,
    required String instructions,
    required List<AssistantTurn> history,
    required String question,
  });
}
