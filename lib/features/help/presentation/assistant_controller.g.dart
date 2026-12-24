// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assistant_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The questions put to the assistant and its answers, oldest first. Kept only while the app
/// is open, and gone once the customer signs out.

@ProviderFor(AssistantController)
final assistantControllerProvider = AssistantControllerProvider._();

/// The questions put to the assistant and its answers, oldest first. Kept only while the app
/// is open, and gone once the customer signs out.
final class AssistantControllerProvider
    extends $NotifierProvider<AssistantController, List<AssistantTurn>> {
  /// The questions put to the assistant and its answers, oldest first. Kept only while the app
  /// is open, and gone once the customer signs out.
  AssistantControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'assistantControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$assistantControllerHash();

  @$internal
  @override
  AssistantController create() => AssistantController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<AssistantTurn> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<AssistantTurn>>(value),
    );
  }
}

String _$assistantControllerHash() =>
    r'4ae0198cb2935e2ffa8e6d11a8a9149cf71b8e45';

/// The questions put to the assistant and its answers, oldest first. Kept only while the app
/// is open, and gone once the customer signs out.

abstract class _$AssistantController extends $Notifier<List<AssistantTurn>> {
  List<AssistantTurn> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<AssistantTurn>, List<AssistantTurn>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<AssistantTurn>, List<AssistantTurn>>,
              List<AssistantTurn>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
