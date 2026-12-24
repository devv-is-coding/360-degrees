// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'keep_awake_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(keepAwake)
final keepAwakeProvider = KeepAwakeProvider._();

final class KeepAwakeProvider
    extends $FunctionalProvider<KeepAwake, KeepAwake, KeepAwake>
    with $Provider<KeepAwake> {
  KeepAwakeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'keepAwakeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$keepAwakeHash();

  @$internal
  @override
  $ProviderElement<KeepAwake> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  KeepAwake create(Ref ref) {
    return keepAwake(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(KeepAwake value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<KeepAwake>(value),
    );
  }
}

String _$keepAwakeHash() => r'1ef7324c404e4dad76351d6f513f2c4462a5eb5b';
