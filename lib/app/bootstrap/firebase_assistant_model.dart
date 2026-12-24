import 'package:dgte_degrees/app/bootstrap/firebase_setup.dart';
import 'package:dgte_degrees/features/help/data/assistant_failure.dart';
import 'package:dgte_degrees/features/help/data/assistant_model.dart';
import 'package:dgte_degrees/features/help/data/assistant_turn.dart';
import 'package:dgte_degrees/firebase_options.dart';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// The [AssistantModel] of the app: Gemini through Firebase AI Logic on the free plan. Only
/// `lib/main.dart` names it. No key of a model is in the app; App Check tells Google the
/// request comes from it.
///
/// It runs on a Firebase app of its own, without Firebase Auth: on the default one the SDK
/// would send the customer's sign-in token, which has their email in it, along with every
/// question.
class FirebaseAssistantModel implements AssistantModel {
  /// A stable model that needs no billing account (Firebase, *Supported models*, Dec 2026).
  static const String _model = 'gemini-3.5-flash-lite';

  static const String _appName = 'assistant';

  Future<FirebaseApp>? _app;

  @override
  Stream<String> answer({
    required String instructions,
    required List<AssistantTurn> history,
    required String question,
  }) async* {
    try {
      final app = await (_app ??= _start());
      final model = FirebaseAI.googleAI(app: app).generativeModel(
        model: _model,
        systemInstruction: Content.system(instructions),
        generationConfig: GenerationConfig(
          maxOutputTokens: 1024,
          temperature: 0.2,
        ),
      );
      final pieces = model.generateContentStream([
        for (final turn in history) ...[
          Content.text(turn.question),
          Content.model([TextPart(turn.answer)]),
        ],
        Content.text(question),
      ]);
      await for (final piece in pieces) {
        if (piece.text case final text? when text.isNotEmpty) yield text;
      }
    } on Exception catch (e) {
      throw assistantFailure(e);
    }
  }

  Future<FirebaseApp> _start() async {
    try {
      final app = await Firebase.initializeApp(
        name: _appName,
        options: DefaultFirebaseOptions.currentPlatform,
      );
      await activateAppCheck(app);
      return app;
    } on Object {
      // So the next question tries again.
      _app = null;
      rethrow;
    }
  }
}

/// What a failure of the SDK means to the customer.
@visibleForTesting
AssistantFailure assistantFailure(Exception error) {
  final problem = switch (error) {
    QuotaExceeded() => AssistantProblem.busy,
    ServiceApiNotEnabled() ||
    InvalidApiKey() ||
    UnsupportedUserLocation() => AssistantProblem.unavailable,
    ServerException(:final message) ||
    FirebaseAIException(:final message) => _problemOf(message),
    _
        when '$error'.contains('SocketException') ||
            '$error'.contains('ClientException') =>
      AssistantProblem.offline,
    _ => AssistantProblem.unavailable,
  };
  return AssistantFailure(problem, '${error.runtimeType}');
}

AssistantProblem _problemOf(String message) {
  if (message.contains('blocked')) return AssistantProblem.refused;
  // "The model is overloaded", or 503 and 429 written out.
  final isBusy = RegExp(
    'overloaded|exhausted|high demand|too many|50[03]|429',
    caseSensitive: false,
  ).hasMatch(message);
  return isBusy ? AssistantProblem.busy : AssistantProblem.unavailable;
}
