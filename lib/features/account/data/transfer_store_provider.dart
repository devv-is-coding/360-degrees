import 'package:dgte_degrees/features/account/data/secure_transfer_store.dart';
import 'package:dgte_degrees/features/account/data/transfer_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'transfer_store_provider.g.dart';

/// The app's [TransferStore]. Tests override it with one in memory.
@Riverpod(keepAlive: true)
TransferStore transferStore(Ref ref) => SecureTransferStore();
