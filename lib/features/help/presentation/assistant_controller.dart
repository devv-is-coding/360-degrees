import 'dart:async';

import 'package:dgte_degrees/core/auth/session_controller.dart';
import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/help/data/assistant_facts.dart';
import 'package:dgte_degrees/features/help/data/assistant_facts_repository_provider.dart';
import 'package:dgte_degrees/features/help/data/assistant_failure.dart';
import 'package:dgte_degrees/features/help/data/assistant_model_provider.dart';
import 'package:dgte_degrees/features/help/data/assistant_turn.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'assistant_controller.g.dart';

/// The questions put to the assistant and its answers, oldest first. Kept only while the app
/// is open, and gone once the customer signs out.
@Riverpod(keepAlive: true)
class AssistantController extends _$AssistantController {
  /// How many earlier answers the model is reminded of.
  static const int _remembered = 6;

  /// How long to wait for the first or the next piece of an answer.
  static const Duration _patience = Duration(seconds: 30);

  StreamSubscription<String>? _answering;

  @override
  List<AssistantTurn> build() {
    ref
      ..onDispose(() => _answering?.cancel())
      ..listen(sessionControllerProvider, (previous, next) {
        final before = previous?.value;
        if (before is SignedIn && next.value != before) clear();
      });
    return const [];
  }

  bool get _isAnswering => state.isNotEmpty && state.last.isAnswering;

  /// Asks [question], unless an answer is still coming.
  void ask(String question) {
    if (_isAnswering) return;
    unawaited(_answer(state, question));
  }

  /// Asks the last question again after it failed.
  void askAgain() {
    if (state.isEmpty || state.last.problem == null) return;
    unawaited(_answer(state.sublist(0, state.length - 1), state.last.question));
  }

  void clear() {
    unawaited(_answering?.cancel());
    _answering = null;
    state = const [];
  }

  Future<void> _answer(List<AssistantTurn> before, String question) async {
    var turn = AssistantTurn(question: question, isAnswering: true);
    void show(AssistantTurn next) {
      turn = next;
      state = [...before, next];
    }

    /// Whether this answer is still the one awaited, not cleared or asked again since.
    bool isCurrent() =>
        ref.mounted && state.isNotEmpty && identical(state.last, turn);

    show(turn);
    final AssistantFacts facts;
    try {
      // Read for each question: prices change.
      facts = await ref.read(assistantFactsRepositoryProvider).facts();
    } on ApiFailure catch (failure) {
      if (isCurrent()) {
        show(
          turn.withProblem(switch (failure) {
            ApiNetworkFailure() => AssistantProblem.offline,
            ApiRateLimited() || ApiUnavailable() => AssistantProblem.busy,
            _ => AssistantProblem.unavailable,
          }),
        );
      }
      return;
    }
    if (!isCurrent()) return;

    final answered = [
      for (final turn in before)
        if (turn.isAnswered) turn,
    ];
    _answering = ref
        .read(assistantModelProvider)
        .answer(
          model: facts.model,
          instructions: facts.instructions,
          history: answered.length > _remembered
              ? answered.sublist(answered.length - _remembered)
              : answered,
          question: question,
        )
        .timeout(
          _patience,
          onTimeout: (sink) => sink
            // The facts just came, so it is not the phone.
            ..addError(const AssistantFailure(AssistantProblem.busy))
            ..close(),
        )
        .listen(
          (piece) =>
              show(turn.withAnswer('${turn.answer}$piece', isAnswering: true)),
          onError: (Object error) => show(
            turn.withProblem(
              error is AssistantFailure
                  ? error.problem
                  : AssistantProblem.unavailable,
            ),
          ),
          onDone: () {
            if (turn.problem != null) return;
            final answer = turn.answer.trim();
            show(
              answer.isEmpty
                  ? turn.withProblem(AssistantProblem.refused)
                  : turn.withAnswer(answer, isAnswering: false),
            );
          },
          cancelOnError: true,
        );
  }
}
