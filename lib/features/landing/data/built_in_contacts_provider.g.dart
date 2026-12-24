// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'built_in_contacts_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Contact details built into the page, for what the agency has not set in app-config, which
/// wins. None now: only the agency's real details may go here, never placeholders.

@ProviderFor(builtInContacts)
final builtInContactsProvider = BuiltInContactsProvider._();

/// Contact details built into the page, for what the agency has not set in app-config, which
/// wins. None now: only the agency's real details may go here, never placeholders.

final class BuiltInContactsProvider
    extends
        $FunctionalProvider<LandingContacts, LandingContacts, LandingContacts>
    with $Provider<LandingContacts> {
  /// Contact details built into the page, for what the agency has not set in app-config, which
  /// wins. None now: only the agency's real details may go here, never placeholders.
  BuiltInContactsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'builtInContactsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$builtInContactsHash();

  @$internal
  @override
  $ProviderElement<LandingContacts> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LandingContacts create(Ref ref) {
    return builtInContacts(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LandingContacts value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LandingContacts>(value),
    );
  }
}

String _$builtInContactsHash() => r'4c131d0c066039b5a492918ed3109fb08350fed4';
