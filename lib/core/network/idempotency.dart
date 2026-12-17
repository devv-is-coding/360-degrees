import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

/// The `Idempotency-Key` of one booking attempt (docs/API.md, *Bookings*).
///
/// Make one with [IdempotencyKey.newAttempt] when the customer starts an attempt, and send
/// the same one on every retry of that attempt, so a retry after a timeout books once.
@immutable
class IdempotencyKey {
  IdempotencyKey.newAttempt() : value = const Uuid().v4();

  static const String headerName = 'Idempotency-Key';

  final String value;

  /// The request header carrying this key.
  Map<String, String> get header => {headerName: value};

  @override
  bool operator ==(Object other) =>
      other is IdempotencyKey && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'IdempotencyKey($value)';
}
