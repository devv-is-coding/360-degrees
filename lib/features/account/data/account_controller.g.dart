// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The signed-in customer's account; null for a guest. It follows the session, so a sign-out
/// leaves nothing of the customer behind. Read again with `ref.invalidate`.

@ProviderFor(AccountController)
final accountControllerProvider = AccountControllerProvider._();

/// The signed-in customer's account; null for a guest. It follows the session, so a sign-out
/// leaves nothing of the customer behind. Read again with `ref.invalidate`.
final class AccountControllerProvider
    extends $AsyncNotifierProvider<AccountController, Account?> {
  /// The signed-in customer's account; null for a guest. It follows the session, so a sign-out
  /// leaves nothing of the customer behind. Read again with `ref.invalidate`.
  AccountControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountControllerHash();

  @$internal
  @override
  AccountController create() => AccountController();
}

String _$accountControllerHash() => r'ddc27b79bc0605a3039ebb86af1862c288851a9f';

/// The signed-in customer's account; null for a guest. It follows the session, so a sign-out
/// leaves nothing of the customer behind. Read again with `ref.invalidate`.

abstract class _$AccountController extends $AsyncNotifier<Account?> {
  FutureOr<Account?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Account?>, Account?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Account?>, Account?>,
              AsyncValue<Account?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
