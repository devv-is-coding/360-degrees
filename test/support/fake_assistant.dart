import 'dart:async';

import 'package:dgte_degrees/features/help/data/assistant_consent_store.dart';
import 'package:dgte_degrees/features/help/data/assistant_model.dart';
import 'package:dgte_degrees/features/help/data/assistant_turn.dart';

typedef AssistantAsk = ({
  String model,
  String instructions,
  List<AssistantTurn> history,
  String question,
});

/// An [AssistantModel] that answers what the test writes into [answers].
class FakeAssistantModel implements AssistantModel {
  final List<AssistantAsk> asked = [];

  /// The answer being written, one for each question.
  final List<StreamController<String>> answers = [];

  @override
  Stream<String> answer({
    required String model,
    required String instructions,
    required List<AssistantTurn> history,
    required String question,
  }) {
    asked.add((
      model: model,
      instructions: instructions,
      history: history,
      question: question,
    ));
    final answer = StreamController<String>(
      sync: true,
      // A future of the test's own clock: without one, ending the stream waits for the real one.
      onCancel: () async {},
    );
    answers.add(answer);
    return answer.stream;
  }
}

class MemoryAssistantConsentStore implements AssistantConsentStore {
  MemoryAssistantConsentStore({this.given = false});

  bool given;

  @override
  Future<bool> read() async => given;

  @override
  Future<void> write({required bool given}) async => this.given = given;
}
