// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_store_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The app's [TransferStore]. Tests override it with one in memory.

@ProviderFor(transferStore)
final transferStoreProvider = TransferStoreProvider._();

/// The app's [TransferStore]. Tests override it with one in memory.

final class TransferStoreProvider
    extends $FunctionalProvider<TransferStore, TransferStore, TransferStore>
    with $Provider<TransferStore> {
  /// The app's [TransferStore]. Tests override it with one in memory.
  TransferStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transferStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$transferStoreHash();

  @$internal
  @override
  $ProviderElement<TransferStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TransferStore create(Ref ref) {
    return transferStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TransferStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TransferStore>(value),
    );
  }
}

String _$transferStoreHash() => r'48ec09d363fbc7f261d1f7b0b77d62a4a59a37e9';
