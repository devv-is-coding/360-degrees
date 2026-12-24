// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assistant_facts_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(assistantFactsRepository)
final assistantFactsRepositoryProvider = AssistantFactsRepositoryProvider._();

final class AssistantFactsRepositoryProvider
    extends
        $FunctionalProvider<
          AssistantFactsRepository,
          AssistantFactsRepository,
          AssistantFactsRepository
        >
    with $Provider<AssistantFactsRepository> {
  AssistantFactsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'assistantFactsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$assistantFactsRepositoryHash();

  @$internal
  @override
  $ProviderElement<AssistantFactsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AssistantFactsRepository create(Ref ref) {
    return assistantFactsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AssistantFactsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AssistantFactsRepository>(value),
    );
  }
}

String _$assistantFactsRepositoryHash() =>
    r'f6281b0e14558b7eebe5592b9127ddc57d7ba073';
