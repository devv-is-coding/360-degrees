// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assistant_model_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Who answers. `lib/main.dart` puts the real model in; it is not named here so that only the
/// app carries it.

@ProviderFor(assistantModel)
final assistantModelProvider = AssistantModelProvider._();

/// Who answers. `lib/main.dart` puts the real model in; it is not named here so that only the
/// app carries it.

final class AssistantModelProvider
    extends $FunctionalProvider<AssistantModel, AssistantModel, AssistantModel>
    with $Provider<AssistantModel> {
  /// Who answers. `lib/main.dart` puts the real model in; it is not named here so that only the
  /// app carries it.
  AssistantModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'assistantModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$assistantModelHash();

  @$internal
  @override
  $ProviderElement<AssistantModel> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AssistantModel create(Ref ref) {
    return assistantModel(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AssistantModel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AssistantModel>(value),
    );
  }
}

String _$assistantModelHash() => r'5c8e7fa208a6f4a5bbad001fcb52e6f56bd380fd';
