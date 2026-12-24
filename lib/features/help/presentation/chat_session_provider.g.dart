// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_session_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the customer signed in with [session] has the Firebase session the messages need.
/// Waits a while for a Firebase sign-in still on its way: someone who signs in to chat gets
/// here first. One that takes longer is looked at again when it is done.

@ProviderFor(chatSession)
final chatSessionProvider = ChatSessionFamily._();

/// Whether the customer signed in with [session] has the Firebase session the messages need.
/// Waits a while for a Firebase sign-in still on its way: someone who signs in to chat gets
/// here first. One that takes longer is looked at again when it is done.

final class ChatSessionProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  /// Whether the customer signed in with [session] has the Firebase session the messages need.
  /// Waits a while for a Firebase sign-in still on its way: someone who signs in to chat gets
  /// here first. One that takes longer is looked at again when it is done.
  ChatSessionProvider._({
    required ChatSessionFamily super.from,
    required SignedIn super.argument,
  }) : super(
         retry: null,
         name: r'chatSessionProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chatSessionHash();

  @override
  String toString() {
    return r'chatSessionProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    final argument = this.argument as SignedIn;
    return chatSession(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ChatSessionProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chatSessionHash() => r'11e63bf561cc91d52c237dc077620384482939d0';

/// Whether the customer signed in with [session] has the Firebase session the messages need.
/// Waits a while for a Firebase sign-in still on its way: someone who signs in to chat gets
/// here first. One that takes longer is looked at again when it is done.

final class ChatSessionFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<bool>, SignedIn> {
  ChatSessionFamily._()
    : super(
        retry: null,
        name: r'chatSessionProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Whether the customer signed in with [session] has the Firebase session the messages need.
  /// Waits a while for a Firebase sign-in still on its way: someone who signs in to chat gets
  /// here first. One that takes longer is looked at again when it is done.

  ChatSessionProvider call(SignedIn session) =>
      ChatSessionProvider._(argument: session, from: this);

  @override
  String toString() => r'chatSessionProvider';
}
