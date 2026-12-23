import 'package:flutter/foundation.dart';

/// The request a customer is waiting on, and the token good only for following it.
@immutable
class TransferKey {
  const TransferKey({required this.id, required this.token});

  final int id;
  final String token;

  @override
  bool operator ==(Object other) =>
      other is TransferKey && other.id == id && other.token == token;

  @override
  int get hashCode => Object.hash(id, token);

  @override
  String toString() => 'TransferKey($id, <token>)';
}

/// Where the [TransferKey] is kept between launches, apart from the session's token: the
/// decision can take days.
abstract interface class TransferStore {
  Future<TransferKey?> read();

  Future<void> write(TransferKey key);

  Future<void> delete();
}
