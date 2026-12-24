// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_room_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where chats live. `lib/main.dart` puts the Firestore one in; it is not named here so that
/// only the app carries Firestore.

@ProviderFor(chatRoom)
final chatRoomProvider = ChatRoomProvider._();

/// Where chats live. `lib/main.dart` puts the Firestore one in; it is not named here so that
/// only the app carries Firestore.

final class ChatRoomProvider
    extends $FunctionalProvider<ChatRoom, ChatRoom, ChatRoom>
    with $Provider<ChatRoom> {
  /// Where chats live. `lib/main.dart` puts the Firestore one in; it is not named here so that
  /// only the app carries Firestore.
  ChatRoomProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatRoomProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatRoomHash();

  @$internal
  @override
  $ProviderElement<ChatRoom> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ChatRoom create(Ref ref) {
    return chatRoom(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatRoom value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatRoom>(value),
    );
  }
}

String _$chatRoomHash() => r'ec9c14754461eef7b730fd6aebfca0d56dcd33a0';
