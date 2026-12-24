import 'package:dgte_degrees/core/network/api_client_provider.dart';
import 'package:dgte_degrees/features/check_in/data/check_in_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'check_in_repository_provider.g.dart';

@Riverpod(keepAlive: true)
CheckInRepository checkInRepository(Ref ref) =>
    CheckInRepository(ref.watch(apiClientProvider));
