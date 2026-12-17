/// The connection override for the local Docker stack, in debug and profile builds only ([AppEnvironment]'s
/// `devConnectHost`). On the web there are no sockets to redirect, so it is unsupported there.
library;

export 'dev_connection_stub.dart' if (dart.library.io) 'dev_connection_io.dart';
