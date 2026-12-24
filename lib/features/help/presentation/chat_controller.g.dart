// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The chat with an agent of the customer signed in with [session]: the open one, the one that
/// ended while they looked at it, or null.
///
/// It follows the chat's status live. The backend writes the live copy a moment after the chat
/// is asked for, so listening can fail at first: until it works, the API is asked now and then.

@ProviderFor(ChatController)
final chatControllerProvider = ChatControllerFamily._();

/// The chat with an agent of the customer signed in with [session]: the open one, the one that
/// ended while they looked at it, or null.
///
/// It follows the chat's status live. The backend writes the live copy a moment after the chat
/// is asked for, so listening can fail at first: until it works, the API is asked now and then.
final class ChatControllerProvider
    extends $AsyncNotifierProvider<ChatController, AgentChat?> {
  /// The chat with an agent of the customer signed in with [session]: the open one, the one that
  /// ended while they looked at it, or null.
  ///
  /// It follows the chat's status live. The backend writes the live copy a moment after the chat
  /// is asked for, so listening can fail at first: until it works, the API is asked now and then.
  ChatControllerProvider._({
    required ChatControllerFamily super.from,
    required SignedIn super.argument,
  }) : super(
         retry: null,
         name: r'chatControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chatControllerHash();

  @override
  String toString() {
    return r'chatControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ChatController create() => ChatController();

  @override
  bool operator ==(Object other) {
    return other is ChatControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chatControllerHash() => r'b856e6f4fc428470caebe096c0cc8bc45e85b5ee';

/// The chat with an agent of the customer signed in with [session]: the open one, the one that
/// ended while they looked at it, or null.
///
/// It follows the chat's status live. The backend writes the live copy a moment after the chat
/// is asked for, so listening can fail at first: until it works, the API is asked now and then.

final class ChatControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ChatController,
          AsyncValue<AgentChat?>,
          AgentChat?,
          FutureOr<AgentChat?>,
          SignedIn
        > {
  ChatControllerFamily._()
    : super(
        retry: null,
        name: r'chatControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The chat with an agent of the customer signed in with [session]: the open one, the one that
  /// ended while they looked at it, or null.
  ///
  /// It follows the chat's status live. The backend writes the live copy a moment after the chat
  /// is asked for, so listening can fail at first: until it works, the API is asked now and then.

  ChatControllerProvider call(SignedIn session) =>
      ChatControllerProvider._(argument: session, from: this);

  @override
  String toString() => r'chatControllerProvider';
}

/// The chat with an agent of the customer signed in with [session]: the open one, the one that
/// ended while they looked at it, or null.
///
/// It follows the chat's status live. The backend writes the live copy a moment after the chat
/// is asked for, so listening can fail at first: until it works, the API is asked now and then.

abstract class _$ChatController extends $AsyncNotifier<AgentChat?> {
  late final _$args = ref.$arg as SignedIn;
  SignedIn get session => _$args;

  FutureOr<AgentChat?> build(SignedIn session);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AgentChat?>, AgentChat?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AgentChat?>, AgentChat?>,
              AsyncValue<AgentChat?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
