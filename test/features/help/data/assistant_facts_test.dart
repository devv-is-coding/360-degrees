import 'package:dgte_degrees/features/help/data/assistant_facts.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/fixtures.dart';

void main() {
  test("gives the model the agency's instructions, then every fact", () {
    final facts = AssistantFacts.fromJson({
      ...fixture('assistant_context.json')! as Map<String, Object?>,
      'opening_hours': '8 to 5',
    }).instructions;
    expect(facts, startsWith("You are the assistant in Dumaguete Tours' app."));
    expect(facts, contains('"deposit_percentage":30'));
    expect(facts, contains('₱1,299.00'));
    // One the app does not know yet.
    expect(facts, contains('"opening_hours":"8 to 5"'));
    expect('You are the assistant'.allMatches(facts), hasLength(1));
  });

  test('the model to ask is no fact', () {
    final facts = AssistantFacts.fromJson(
      fixture('assistant_context.json')! as Map<String, Object?>,
    );
    expect(facts.model, 'gemini-3.5-flash-lite');
    expect(facts.instructions, isNot(contains('gemini')));
  });
}
