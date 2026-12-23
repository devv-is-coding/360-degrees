import 'package:dgte_degrees/features/account/data/transfer_request.dart';
import 'package:dgte_degrees/features/account/data/transfer_status.dart';
import 'package:flutter/foundation.dart';

/// How far a request to move here has come. The two cases are one sealed family, so they share
/// this file.
@immutable
sealed class TransferProgress {
  const TransferProgress();

  /// Whether the other agency let the customer go: they can sign in here.
  bool get isGranted => switch (this) {
    TransferOpen(:final request) => request.status == TransferStatus.released,
    TransferEnded() => true,
  };
}

/// The request, as the API last gave it.
final class TransferOpen extends TransferProgress {
  const TransferOpen(this.request);

  final TransferRequest request;
}

/// The request's own token stopped working, which happens once the other agency lets the
/// customer go (docs/API.md, *Once released*): they can sign in here now.
final class TransferEnded extends TransferProgress {
  const TransferEnded();
}
