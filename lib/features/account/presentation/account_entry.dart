import 'dart:async';

import 'package:dgte_degrees/app/router/app_route.dart';
import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:dgte_degrees/features/account/data/auth_service.dart';
import 'package:dgte_degrees/features/account/data/auth_service_provider.dart';
import 'package:dgte_degrees/features/account/data/transfer_controller.dart';
import 'package:dgte_degrees/features/account/data/transfer_proof.dart';
import 'package:dgte_degrees/shared/forms/submission.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// What signing in and signing up share: going on with Google, and asking to move here when the
/// account turns out to be with another agency.
mixin AccountEntry<T extends ConsumerStatefulWidget> on Submission<T> {
  /// Where the customer came from, to go back there once signed in.
  @protected
  String? get returnTo;

  @protected
  late final AuthService auth;

  /// How the customer just proved an account that is with another agency.
  TransferProof? _moveProof;

  /// Whether the last try was with Google.
  @protected
  bool get triedGoogle => _triedGoogle;
  bool _triedGoogle = false;

  @override
  void initState() {
    super.initState();
    auth = ref.read(authServiceProvider);
  }

  @override
  void dispose() {
    dropProof();
    super.dispose();
  }

  /// Forgets who was asking to move, and leaves Firebase if that was with Google. Every other
  /// way in starts with this.
  @protected
  void dropProof() {
    if (_moveProof is GoogleProof) unawaited(auth.leaveFirebase());
    _moveProof = null;
    _triedGoogle = false;
  }

  /// Signs in with Google; a first time makes the account.
  @protected
  Future<void> enterWithGoogle() {
    dropProof();
    _triedGoogle = true;
    return run(() => orOfferMove(auth.signInWithGoogle(), const GoogleProof()));
  }

  /// [signIn], keeping [proof] when the account is with another agency.
  @protected
  Future<void> orOfferMove(Future<void> signIn, TransferProof proof) async {
    try {
      await signIn;
    } on ApiRefusal catch (failure) {
      if (failure.code == AuthService.otherAgencyCode) _moveProof = proof;
      rethrow;
    }
  }

  /// Asks to move the account here; null when there is none to move.
  @protected
  VoidCallback? get onAskToMove => switch (_moveProof) {
    null => null,
    final proof => () => unawaited(_askToMove(proof)),
  };

  Future<void> _askToMove(TransferProof proof) async {
    final asked = await run(
      () => ref.read(transferControllerProvider.notifier).ask(proof),
    );
    if (!asked) return;
    _moveProof = null;
    if (mounted) open(AppRoute.movePath);
  }

  @protected
  void open(String path, {Object? extra}) =>
      context.go(AppRoute.withReturn(path, returnTo), extra: extra);
}
