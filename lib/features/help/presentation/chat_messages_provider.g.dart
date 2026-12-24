// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_messages_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The messages at [path], oldest first, for the customer signed in with [session].

@ProviderFor(chatMessages)
final chatMessagesProvider = ChatMessagesFamily._();

/// The messages at [path], oldest first, for the customer signed in with [session].

final class ChatMessagesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ChatMessage>>,
          List<ChatMessage>,
          Stream<List<ChatMessage>>
        >
    with
        $FutureModifier<List<ChatMessage>>,
        $StreamProvider<List<ChatMessage>> {
  /// The messages at [path], oldest first, for the customer signed in with [session].
  ChatMessagesProvider._({
    required ChatMessagesFamily super.from,
    required (SignedIn, String) super.argument,
  }) : super(
         retry: null,
         name: r'chatMessagesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chatMessagesHash();

  @override
  String toString() {
    return r'chatMessagesProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $StreamProviderElement<List<ChatMessage>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<ChatMessage>> create(Ref ref) {
    final argument = this.argument as (SignedIn, String);
    return chatMessages(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is ChatMessagesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chatMessagesHash() => r'971efcd0e7d7f6968d322ffe81cacecc14d1d9c0';

/// The messages at [path], oldest first, for the customer signed in with [session].

final class ChatMessagesFamily extends $Family
    with
        $FunctionalFamilyOverride<
          Stream<List<ChatMessage>>,
          (SignedIn, String)
        > {
  ChatMessagesFamily._()
    : super(
        retry: null,
        name: r'chatMessagesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The messages at [path], oldest first, for the customer signed in with [session].

  ChatMessagesProvider call(SignedIn session, String path) =>
      ChatMessagesProvider._(argument: (session, path), from: this);

  @override
  String toString() => r'chatMessagesProvider';
}
