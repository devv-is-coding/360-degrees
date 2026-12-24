import 'package:dgte_degrees/core/network/api_client_provider.dart';
import 'package:dgte_degrees/features/help/data/assistant_facts_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'assistant_facts_repository_provider.g.dart';

@Riverpod(keepAlive: true)
AssistantFactsRepository assistantFactsRepository(Ref ref) =>
    AssistantFactsRepository(ref.watch(apiClientProvider));
