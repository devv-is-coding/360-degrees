// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_after_sign_in.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The trip whose heart a guest tapped, on their way to sign in. The home screen takes it when
/// they are back: it is saved if they signed in, and forgotten if they gave up.

@ProviderFor(SaveAfterSignIn)
final saveAfterSignInProvider = SaveAfterSignInProvider._();

/// The trip whose heart a guest tapped, on their way to sign in. The home screen takes it when
/// they are back: it is saved if they signed in, and forgotten if they gave up.
final class SaveAfterSignInProvider
    extends $NotifierProvider<SaveAfterSignIn, ListingSummary?> {
  /// The trip whose heart a guest tapped, on their way to sign in. The home screen takes it when
  /// they are back: it is saved if they signed in, and forgotten if they gave up.
  SaveAfterSignInProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveAfterSignInProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveAfterSignInHash();

  @$internal
  @override
  SaveAfterSignIn create() => SaveAfterSignIn();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ListingSummary? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ListingSummary?>(value),
    );
  }
}

String _$saveAfterSignInHash() => r'0f7a524d9f21c46eb8ca2bbaefb4e9f5b4f63b71';

/// The trip whose heart a guest tapped, on their way to sign in. The home screen takes it when
/// they are back: it is saved if they signed in, and forgotten if they gave up.

abstract class _$SaveAfterSignIn extends $Notifier<ListingSummary?> {
  ListingSummary? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ListingSummary?, ListingSummary?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ListingSummary?, ListingSummary?>,
              ListingSummary?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
