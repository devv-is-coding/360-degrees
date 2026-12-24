import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/features/help/data/assistant_facts.dart';

/// Reads what the assistant answers from (docs/API.md, *Assistant*).
class AssistantFactsRepository {
  AssistantFactsRepository(this._api);

  final ApiClient _api;

  Future<AssistantFacts> facts() => _api.get(
    'assistant/context',
    decode: (data) => AssistantFacts.fromJson(data! as Map<String, Object?>),
  );
}
