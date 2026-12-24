import 'dart:async';

import 'package:dgte_degrees/core/auth/session_state.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/help/data/agent_chat.dart';
import 'package:dgte_degrees/features/help/data/chat_repository.dart';
import 'package:dgte_degrees/features/help/data/chat_repository_provider.dart';
import 'package:dgte_degrees/features/help/data/chat_room_provider.dart';
import 'package:dgte_degrees/features/help/data/chat_status.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chat_controller.g.dart';

/// The chat with an agent of the customer signed in with [session]: the open one, the one that
/// ended while they looked at it, or null.
///
/// It follows the chat's status live. The backend writes the live copy a moment after the chat
/// is asked for, so listening can fail at first: until it works, the API is asked now and then.
@riverpod
class ChatController extends _$ChatController {
  static const Duration _firstWait = Duration(seconds: 3);
  static const Duration _longestWait = Duration(seconds: 30);

  StreamSubscription<ChatStatus>? _following;

  /// The chat [_following] listens to, and what it heard last.
  String? _followedId;
  ChatStatus? _heard;
  Timer? _tryAgain;

  /// How many times the customer opened, withdrew, ended or left a chat.
  int _actions = 0;
  Duration _wait = _firstWait;

  ChatRepository get _repository => ref.read(chatRepositoryProvider);

  @override
  Future<AgentChat?> build(SignedIn session) async {
    ref.onDispose(_stopFollowing);
    final chat = await ref.watch(chatRepositoryProvider).current();
    if (ref.mounted) _follow(chat);
    return chat;
  }

  /// Asks for an agent, about [message]. False when a chat was open already: that one shows,
  /// and [message] was not sent.
  Future<bool> open(String message) async {
    try {
      _act(await _repository.open(message));
      return true;
    } on ApiRefusal catch (refusal) {
      if (refusal.code != ChatRepository.alreadyOpen) rethrow;
      // Opened on another phone, or by a try whose answer got lost.
      final chat = await _repository.current();
      _act(chat);
      return chat?.openingMessage == message;
    }
  }

  /// Withdraws the chat; true once it is gone. One an agent took just now stays, and opens.
  Future<bool> withdraw() async {
    final chat = state.value;
    if (chat == null) return true;
    try {
      await _repository.withdraw(chat.id);
      _act(null);
      return true;
    } on ApiRefusal catch (refusal) {
      if (refusal.code != ChatRepository.alreadyTaken &&
          refusal.code != ChatRepository.notOpen) {
        rethrow;
      }
      await _readAgain();
      return false;
    }
  }

  /// Ends the chat; its messages stay readable.
  Future<void> close() async {
    final chat = state.value;
    if (chat == null) return;
    try {
      _act(await _repository.close(chat.id));
    } on ApiRefusal catch (refusal) {
      if (refusal.code != ChatRepository.notOpen) rethrow;
      await _readAgain();
    }
  }

  /// Leaves the chat that ended.
  void forget() => _act(null);

  /// Reads where the chat stands, for a customer coming back to it. A failure changes nothing.
  Future<void> refresh() async {
    if (!(state.value?.isOpen ?? true)) return;
    try {
      await _readAgain();
    } on ApiFailure {
      // What is on the screen still holds as far as anyone knows.
    }
  }

  Future<void> _readAgain() async {
    final before = state.value;
    final actions = _actions;
    final now = await _repository.current();
    // Read before the customer did something: that is what counts.
    if (actions != _actions) return;
    // Nothing open: the one being shown has ended. An agent may have taken and ended it
    // between two reads.
    final hasEnded =
        before != null &&
        (before.status == ChatStatus.active || _heard == ChatStatus.closed);
    _take(
      now ?? (hasEnded ? before.copyWith(status: ChatStatus.closed) : null),
    );
  }

  /// Takes what became of the [chat] the customer just did something with.
  void _act(AgentChat? chat) {
    _actions++;
    _take(chat);
  }

  void _take(AgentChat? chat) {
    if (!ref.mounted) return;
    state = AsyncData(chat);
    _follow(chat);
  }

  void _follow(AgentChat? chat) {
    // Listening anew would only repeat what was heard already.
    if (chat != null && chat.isOpen && chat.id == _followedId) return;
    _stopFollowing();
    if (chat == null || !chat.isOpen) return;
    _followedId = chat.id;
    _following = ref
        .read(chatRoomProvider)
        .status(chat.firestorePath)
        .listen(
          (status) {
            _wait = _firstWait;
            _heard = status;
            // Who took it, and what became of it, is for the API to say.
            if (status != state.value?.status) _readSoon(Duration.zero);
          },
          onError: (Object _) {
            _followedId = null;
            _readSoon(_wait);
          },
          cancelOnError: true,
        );
  }

  void _readSoon(Duration wait) {
    _tryAgain?.cancel();
    _tryAgain = Timer(wait, () async {
      _wait = _wait * 2 > _longestWait ? _longestWait : _wait * 2;
      try {
        await _readAgain();
      } on ApiFailure {
        if (ref.mounted) _readSoon(_wait);
      }
    });
  }

  void _stopFollowing() {
    unawaited(_following?.cancel());
    _following = null;
    _followedId = null;
    _heard = null;
    _tryAgain?.cancel();
  }
}
