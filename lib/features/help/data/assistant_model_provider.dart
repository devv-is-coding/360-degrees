import 'package:dgte_degrees/features/help/data/assistant_model.dart';
import 'package:dgte_degrees/features/help/data/no_assistant_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'assistant_model_provider.g.dart';

/// Who answers. `lib/main.dart` puts the real model in; it is not named here so that only the
/// app carries it.
@Riverpod(keepAlive: true)
AssistantModel assistantModel(Ref ref) => const NoAssistantModel();
