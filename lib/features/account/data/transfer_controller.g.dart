// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The customer's request to move here from another agency (docs/API.md, *Moving to this
/// agency*); null when they have none. Read again with `ref.invalidate`.

@ProviderFor(TransferController)
final transferControllerProvider = TransferControllerProvider._();

/// The customer's request to move here from another agency (docs/API.md, *Moving to this
/// agency*); null when they have none. Read again with `ref.invalidate`.
final class TransferControllerProvider
    extends $AsyncNotifierProvider<TransferController, TransferProgress?> {
  /// The customer's request to move here from another agency (docs/API.md, *Moving to this
  /// agency*); null when they have none. Read again with `ref.invalidate`.
  TransferControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transferControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$transferControllerHash();

  @$internal
  @override
  TransferController create() => TransferController();
}

String _$transferControllerHash() =>
    r'8a2ead76e17b99f475f890b999c6cd2994afcf0c';

/// The customer's request to move here from another agency (docs/API.md, *Moving to this
/// agency*); null when they have none. Read again with `ref.invalidate`.

abstract class _$TransferController extends $AsyncNotifier<TransferProgress?> {
  FutureOr<TransferProgress?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<TransferProgress?>, TransferProgress?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<TransferProgress?>, TransferProgress?>,
              AsyncValue<TransferProgress?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
