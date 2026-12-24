import 'package:dgte_degrees/core/money/money.dart';
import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/booking_payment.dart';
import 'package:dgte_degrees/features/bookings/data/booking_payment_status.dart';
import 'package:dgte_degrees/features/bookings/data/booking_status.dart';
import 'package:dgte_degrees/features/bookings/data/fulfilment_status.dart';
import 'package:dgte_degrees/features/bookings/data/payment_method.dart';
import 'package:dgte_degrees/features/bookings/data/payment_state.dart';
import 'package:dgte_degrees/features/bookings/data/refund_status.dart';
import 'package:dgte_degrees/features/catalog/data/listing_type.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/booking_replies.dart';

Booking _booking([Map<String, Object?> changes = const {}]) =>
    Booking.fromJson(booking(changes));

void main() {
  test("reads docs/API.md's booking", () {
    final read = _booking();

    expect(read.reference, 'BK-QZTR-104233');
    expect(read.status, BookingStatus.pending);
    expect(read.paymentStatus, BookingPaymentStatus.unpaid);
    expect(read.fulfilmentStatus, FulfilmentStatus.notStarted);
    expect(read.balance.formatted, '₱998.00');
    expect(read.expiresAt, DateTime.utc(2026, 12, 13, 1));
    expect(read.createdAt, DateTime.utc(2026, 12, 12, 1));
    final line = read.lines.single;
    expect(line.listingName, 'Apo Island Day Trip');
    expect(line.type, ListingType.tour);
    expect(line.quantity, 2);
    expect(line.adults, 2);
    expect(line.listingSlug, 'apo-island');
    expect(line.imageUrl, isNotNull);
    expect(line.startsOn, CalendarDate.parse('2027-03-10'));
    expect(line.nights, isNull);
    expect(read.reviewed, isFalse);
    expect(line.lineTotal.amountMinor, 99800);
  });

  test("a stay's days are calendar days", () {
    final line = {
      ...(booking()['lines']! as List<Object?>).single! as Map<String, Object?>,
      'type': 'hotel',
      'nights': 2,
      'starts_on': '2027-01-10',
      'ends_on': '2027-01-12',
      'adults': 2,
      'kids': 1,
    };
    final read = _booking({
      'lines': [line],
    }).lines.single;

    expect(read.startsOn, CalendarDate.parse('2027-01-10'));
    expect(read.endsOn, CalendarDate.parse('2027-01-12'));
    expect(read.nights, 2);
  });

  test('unknown statuses parse to unknown', () {
    final read = _booking({
      'status': 'paused',
      'payment_status': 'disputed',
      'fulfilment_status': 'teleported',
      'refunds': [
        refund({'status': 'lost'}),
      ],
    });

    expect(read.status, BookingStatus.unknown);
    expect(read.paymentStatus, BookingPaymentStatus.unknown);
    expect(read.fulfilmentStatus, FulfilmentStatus.unknown);
    expect(read.refunds.single.status, RefundStatus.unknown);
    expect(read.canPay, isFalse);
    expect(read.canCancel, isFalse);
  });

  test("reads docs/API.md's payment, and one of a kind not known yet", () {
    final cash = BookingPayment.fromJson(payment());
    expect(cash.method, PaymentMethod.cash);
    expect(cash.status, PaymentState.succeeded);
    expect(cash.paidAt, DateTime.utc(2026, 12, 12, 2, 15));

    final other = BookingPayment.fromJson(
      payment({'method': 'shells', 'status': 'sent', 'paid_at': null}),
    );
    expect(other.method, PaymentMethod.unknown);
    expect(other.status, PaymentState.unknown);
    expect(other.paidAt, isNull);
  });

  test('can be paid while it is open and something is owed', () {
    expect(_booking().canPay, isTrue);
    expect(_booking({'status': 'approved'}).canPay, isTrue);
    expect(_booking(money(99800, paid: 40000)).canPay, isTrue);
    expect(_booking(money(99800, paid: 99800)).canPay, isFalse);
    for (final status in ['rejected', 'cancelled', 'expired']) {
      expect(_booking({'status': status}).canPay, isFalse, reason: status);
    }
  });

  test('is held only while it waits, unpaid, with a deadline', () {
    expect(_booking().isHeld, isTrue);
    expect(_booking({'expires_at': null}).isHeld, isFalse);
    expect(_booking({'status': 'approved'}).isHeld, isFalse);
    expect(_booking(money(99800, paid: 40000)).isHeld, isFalse);
  });

  test('can be cancelled while it is open and has not started', () {
    expect(_booking().canCancel, isTrue);
    expect(_booking({'status': 'approved'}).canCancel, isTrue);
    expect(_booking({'status': 'expired'}).canCancel, isFalse);
    expect(
      _booking({'status': 'approved', 'fulfilment_status': 'completed'})
          .canCancel,
      isFalse,
    );
  });

  group('checking in', () {
    Map<String, Object?> line(
      String type, {
      String? startsOn = '2026-12-19',
    }) => {
      ...(booking()['lines']! as List<Object?>).single! as Map<String, Object?>,
      'type': type,
      'starts_on': startsOn,
    };
    Booking of(
      List<String> types, {
      String status = 'approved',
      String fulfilment = 'not_started',
    }) => _booking({
      'status': status,
      'fulfilment_status': fulfilment,
      'lines': [for (final type in types) line(type)],
    });

    test('a tour scans its stops, a hotel shows a code, a visa neither', () {
      expect(of(['tour']).canScanStops, isTrue);
      expect(of(['tour']).canShowCode, isFalse);
      expect(of(['hotel']).canScanStops, isFalse);
      expect(of(['hotel']).canShowCode, isTrue);
      expect(of(['visa']).canScanStops, isFalse);
      expect(of(['visa']).canShowCode, isFalse);
    });

    test('only while approved, and before it is over', () {
      for (final (status, fulfilment) in [
        ('pending', 'not_started'),
        ('cancelled', 'not_started'),
        ('approved', 'completed'),
        ('approved', 'no_show'),
      ]) {
        final booked = of(
          ['tour', 'hotel'],
          status: status,
          fulfilment: fulfilment,
        );
        expect(booked.canScanStops, isFalse, reason: '$status $fulfilment');
        expect(booked.canShowCode, isFalse, reason: '$status $fulfilment');
      }
    });

    test('a tour has more stops after the first; a hotel code works once', () {
      expect(of(['tour'], fulfilment: 'checked_in').canScanStops, isTrue);
      expect(of(['hotel'], fulfilment: 'checked_in').canShowCode, isFalse);
      // It may have been the tour they checked in to.
      expect(
        of(['hotel', 'tour'], fulfilment: 'checked_in').canShowCode,
        isTrue,
      );
    });

    test('is near from the day before it starts', () {
      final booked = of(['tour']);
      expect(booked.startsBy(CalendarDate.parse('2026-12-18')), isFalse);
      expect(booked.startsBy(CalendarDate.parse('2026-12-19')), isTrue);
      expect(booked.startsBy(CalendarDate.parse('2026-12-25')), isTrue);
      expect(
        _booking({
          'lines': [line('visa', startsOn: null)],
        }).startsBy(CalendarDate.parse('2026-12-25')),
        isFalse,
      );
    });
  });

  group('a refund', () {
    test('can be asked for once it is paid in full', () {
      expect(_booking().canAskRefund, isFalse);
      expect(_booking(money(99800, paid: 40000)).canAskRefund, isFalse);
      expect(_booking(money(99800, paid: 99800)).canAskRefund, isTrue);
    });

    test('can be asked for on a cancelled booking too', () {
      expect(
        _booking({'status': 'cancelled', ...money(99800, paid: 99800)})
            .canAskRefund,
        isTrue,
      );
    });

    test('waits for the last one to be decided', () {
      expect(
        _booking({
          ...money(99800, paid: 99800),
          'refunds': [refund()],
        }).canAskRefund,
        isFalse,
      );
    });

    test('covers what was paid, less what went back or is on its way', () {
      final read = _booking({
        ...money(99800, paid: 99800, refunded: 10000),
        'refunds': [
          refund({'status': 'processed', 'amount': php(10000)}),
          refund({'status': 'approved', 'amount': php(20000)}),
          refund({'status': 'failed', 'amount': php(5000)}),
          refund({'status': 'rejected', 'amount': php(40000)}),
        ],
      });

      expect(read.refundable, Money.ofMinor(64800, 'PHP'));
      expect(read.canAskRefund, isTrue);
    });

    test('is over once nothing is left', () {
      final read = _booking(money(99800, paid: 99800, refunded: 99800));
      expect(read.refundable.amountMinor, 0);
      expect(read.canAskRefund, isFalse);
    });
  });

  group('can be reviewed', () {
    Map<String, Object?> line(String name, [String? slug]) => {
      ...(booking()['lines']! as List<Object?>).single! as Map<String, Object?>,
      'listing_name': name,
      'listing_slug': slug,
    };

    test('once only', () {
      final paid = {...money(99800, paid: 99800), 'reviewed': true};
      expect(_booking(paid).canReview, isFalse);
    });

    test('once paid in full, whatever went back since', () {
      expect(_booking(money(99800, paid: 99800)).canReview, isTrue);
      expect(
        _booking(money(99800, paid: 99800, refunded: 5000)).canReview,
        isTrue,
      );
      expect(_booking(money(99800, paid: 30000)).canReview, isFalse);
      expect(_booking().canReview, isFalse);
    });

    test('called off, only when money went back', () {
      for (final status in ['cancelled', 'rejected', 'expired']) {
        expect(
          _booking({'status': status, ...money(99800, paid: 99800)}).canReview,
          isFalse,
        );
        expect(
          _booking({
            'status': status,
            ...money(99800, paid: 99800, refunded: 99800),
          }).canReview,
          isTrue,
        );
      }
    });

    test('for several listings, those still on sale', () {
      expect(
        _booking({
          ...money(99800, paid: 99800),
          'lines': [line('A'), line('A')],
        }).canReview,
        isTrue,
      );
      expect(
        _booking({
          ...money(99800, paid: 99800),
          'lines': [line('A'), line('B')],
        }).canReview,
        isFalse,
      );
      final several = _booking({
        ...money(99800, paid: 99800),
        'lines': [line('A', 'a'), line('A', 'a'), line('B'), line('C', 'c')],
      });
      expect(several.canReview, isTrue);
      expect(several.reviewChoices, {'a': 'A', 'c': 'C'});
      expect(_booking(money(99800, paid: 99800)).reviewChoices, isEmpty);
    });
  });
}
