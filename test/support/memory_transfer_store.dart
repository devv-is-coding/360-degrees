import 'package:dgte_degrees/features/account/data/transfer_store.dart';

/// A [TransferStore] in memory, for tests.
class MemoryTransferStore implements TransferStore {
  MemoryTransferStore([this.key]);

  TransferKey? key;

  @override
  Future<TransferKey?> read() async => key;

  @override
  Future<void> write(TransferKey key) async => this.key = key;

  @override
  Future<void> delete() async => key = null;
}
