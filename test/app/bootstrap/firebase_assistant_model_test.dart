import 'dart:io';

import 'package:dgte_degrees/app/bootstrap/firebase_assistant_model.dart';
import 'package:dgte_degrees/features/help/data/assistant_failure.dart';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('failures of the SDK, in what the customer can do about them', () {
    for (final (error, problem) in [
      (QuotaExceeded('Quota exceeded for metric'), AssistantProblem.busy),
      (ServerException('The model is overloaded.'), AssistantProblem.busy),
      (FirebaseAIException('Server Error [503]: '), AssistantProblem.busy),
      (
        FirebaseAIException('Response was blocked due to SAFETY'),
        AssistantProblem.refused,
      ),
      (
        ServerException('Firebase App Check token is invalid.'),
        AssistantProblem.unavailable,
      ),
      (InvalidApiKey('Bad key'), AssistantProblem.unavailable),
      (const SocketException('No route'), AssistantProblem.offline),
      (const FormatException('?'), AssistantProblem.unavailable),
    ]) {
      expect(assistantFailure(error).problem, problem, reason: '$error');
    }
  });

  test('the detail for the log never holds what was said', () {
    expect(
      assistantFailure(ServerException('I am Bea')).toString(),
      isNot(contains('Bea')),
    );
  });
}
