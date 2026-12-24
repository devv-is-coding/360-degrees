import 'package:dgte_degrees/features/check_in/data/check_in_repository.dart';
import 'package:dgte_degrees/features/check_in/data/check_in_repository_provider.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/account_container.dart';
import '../../../support/fake_api.dart';
import '../../../support/fake_firebase_session.dart';
import '../../../support/fixtures.dart';
import '../../../support/memory_token_store.dart';

void main() {
  late FakeApi api;
  late CheckInRepository repository;

  setUp(() {
    api = FakeApi();
    repository = accountContainer(
      api: api,
      tokens: MemoryTokenStore('t1'),
      firebase: FakeFirebaseSession(),
    ).read(checkInRepositoryProvider);
  });

  test("reads the booking's own code", () async {
    api.on('GET', 'bookings/BK-1/qr', [
      FakeReply.json(200, {'data': fixture('check_in/booking_code.json')}),
    ]);

    final code = await repository.bookingCode('BK-1');

    expect(code.code, 'eyJrIjoiYm9va2luZyJ9.c2lnbmF0dXJl');
    expect(code.expiresAt, DateTime.utc(2026, 12, 18, 4, 10));
  });

  test('checks in at a stop with the code scanned there', () async {
    api.on('POST', 'check-ins', [
      FakeReply.json(201, {'data': fixture('check_in/stop.json')}),
    ]);

    final done = await repository.checkIn(booking: 'BK-1', code: 'scanned');

    expect(done.stop, 'Apo Island');
    expect(done.booking, 'BK-QZTR-104233');
    expect(done.checkedInAt, DateTime.utc(2026, 12, 12, 3, 15));
    expect(api.requestsTo('POST', 'check-ins').single.data, {
      'booking': 'BK-1',
      'code': 'scanned',
    });
  });
}
