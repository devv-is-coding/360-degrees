// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assistant_consent.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(assistantConsentStore)
final assistantConsentStoreProvider = AssistantConsentStoreProvider._();

final class AssistantConsentStoreProvider
    extends
        $FunctionalProvider<
          AssistantConsentStore,
          AssistantConsentStore,
          AssistantConsentStore
        >
    with $Provider<AssistantConsentStore> {
  AssistantConsentStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'assistantConsentStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$assistantConsentStoreHash();

  @$internal
  @override
  $ProviderElement<AssistantConsentStore> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AssistantConsentStore create(Ref ref) {
    return assistantConsentStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AssistantConsentStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AssistantConsentStore>(value),
    );
  }
}

String _$assistantConsentStoreHash() =>
    r'c485948d6c774af0a19fd6eeff8ccb84dd347131';

/// Whether the assistant may be asked: only once the notice was read and accepted. The next
/// person to use the phone is asked again.

@ProviderFor(AssistantConsent)
final assistantConsentProvider = AssistantConsentProvider._();

/// Whether the assistant may be asked: only once the notice was read and accepted. The next
/// person to use the phone is asked again.
final class AssistantConsentProvider
    extends $AsyncNotifierProvider<AssistantConsent, bool> {
  /// Whether the assistant may be asked: only once the notice was read and accepted. The next
  /// person to use the phone is asked again.
  AssistantConsentProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'assistantConsentProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$assistantConsentHash();

  @$internal
  @override
  AssistantConsent create() => AssistantConsent();
}

String _$assistantConsentHash() => r'7fb8c61025df56ccb1589fdf810331a3dd120fb0';

/// Whether the assistant may be asked: only once the notice was read and accepted. The next
/// person to use the phone is asked again.

abstract class _$AssistantConsent extends $AsyncNotifier<bool> {
  FutureOr<bool> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
