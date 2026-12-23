import 'package:dgte_degrees/core/money/money.dart';

import 'fake_api.dart';
import 'fixtures.dart';

/// docs/API.md's booking example, with some keys replaced.
Map<String, Object?> booking([Map<String, Object?> changes = const {}]) => {
  ...fixture('bookings/booking.json')! as Map<String, Object?>,
  ...changes,
};

/// The keys of a booking of [total] with [paid] paid and [refunded] back, in minor units.
Map<String, Object?> money(int total, {int paid = 0, int refunded = 0}) => {
  'total': php(total),
  'amount_paid': php(paid),
  'amount_refunded': php(refunded),
  'balance': php(total - paid),
  'payment_status': switch (paid) {
    0 => 'unpaid',
    _ when refunded == paid => 'refunded',
    _ when refunded > 0 => 'partially_refunded',
    _ when paid < total => 'partially_paid',
    _ => 'paid',
  },
};

Map<String, Object?> php(int amountMinor) =>
    Money.ofMinor(amountMinor, 'PHP').toJson();

/// docs/API.md's refund example, with some keys replaced.
Map<String, Object?> refund([Map<String, Object?> changes = const {}]) => {
  ...fixture('bookings/refund.json')! as Map<String, Object?>,
  ...changes,
};

/// docs/API.md's payment example, with some keys replaced.
Map<String, Object?> payment([Map<String, Object?> changes = const {}]) => {
  ...fixture('bookings/payment.json')! as Map<String, Object?>,
  ...changes,
};

FakeReply bookingReply([
  Map<String, Object?> changes = const {},
  int status = 200,
]) => FakeReply.json(status, {'data': booking(changes)});

FakeReply paymentLinkReply(String url) => FakeReply.json(200, {
  'data': {'url': url, 'amount': php(99800)},
});
