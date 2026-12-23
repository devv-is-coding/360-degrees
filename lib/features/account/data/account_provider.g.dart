// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The account to show: what [AccountController] holds, but only while it belongs to the
/// customer signed in now. The controller keeps its last account while it reads the next one,
/// which on a shared phone can be someone else's.

@ProviderFor(account)
final accountProvider = AccountProvider._();

/// The account to show: what [AccountController] holds, but only while it belongs to the
/// customer signed in now. The controller keeps its last account while it reads the next one,
/// which on a shared phone can be someone else's.

final class AccountProvider
    extends
        $FunctionalProvider<
          AsyncValue<Account?>,
          AsyncValue<Account?>,
          AsyncValue<Account?>
        >
    with $Provider<AsyncValue<Account?>> {
  /// The account to show: what [AccountController] holds, but only while it belongs to the
  /// customer signed in now. The controller keeps its last account while it reads the next one,
  /// which on a shared phone can be someone else's.
  AccountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<Account?>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<Account?> create(Ref ref) {
    return account(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Account?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Account?>>(value),
    );
  }
}

String _$accountHash() => r'2fdb644af60d576e5fabfb5959d40dbce99ed3d2';
