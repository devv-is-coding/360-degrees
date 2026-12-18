// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'built_in_contacts_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The agency's Messenger link, office address and opening hours, until app-config sends them
/// (`frontend_needs.md`). Not set yet: fill them in from the agency's real details, never
/// placeholders.

@ProviderFor(builtInContacts)
final builtInContactsProvider = BuiltInContactsProvider._();

/// The agency's Messenger link, office address and opening hours, until app-config sends them
/// (`frontend_needs.md`). Not set yet: fill them in from the agency's real details, never
/// placeholders.

final class BuiltInContactsProvider
    extends
        $FunctionalProvider<LandingContacts, LandingContacts, LandingContacts>
    with $Provider<LandingContacts> {
  /// The agency's Messenger link, office address and opening hours, until app-config sends them
  /// (`frontend_needs.md`). Not set yet: fill them in from the agency's real details, never
  /// placeholders.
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
