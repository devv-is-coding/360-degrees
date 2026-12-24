import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/idempotency.dart';
import 'package:dgte_degrees/core/time/calendar_date.dart';
import 'package:dgte_degrees/features/bookings/data/booking_line_request.dart';
import 'package:dgte_degrees/features/bookings/data/booking_status.dart';
import 'package:dgte_degrees/features/bookings/data/bookings_repository.dart';
import 'package:dgte_degrees/features/bookings/data/refund_status.dart';
import 'package:dgte_degrees/features/bookings/data/untrusted_payment_link.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/booking_replies.dart';
import '../../../support/fake_api.dart';

void main() {
  late FakeApi api;
  late BookingsRepository repository;

  setUp(() {
    api = FakeApi();
    repository = BookingsRepository(
      ApiClient(
        Dio(BaseOptions(baseUrl: 'https://agency.example/api/v1/'))
          ..httpClientAdapter = api,
      ),
    );
  });

  test('books its lines under the key of the attempt', () async {
    api.on('POST', 'bookings', [bookingReply({}, 201)]);
    final key = IdempotencyKey.newAttempt();

    final booked = await repository.book([
      const BookingLineRequest(optionId: 31, quantity: 2, answers: {7: 'P123'}),
      BookingLineRequest(
        optionId: 40,
        quantity: 1,
        startsOn: CalendarDate.parse('2027-01-10'),
        endsOn: CalendarDate.parse('2027-01-12'),
        adults: 2,
        kids: 1,
      ),
    ], key);

    expect(booked.reference, 'BK-QZTR-104233');
    final request = api.requestsTo('POST', 'bookings').single;
    expect(request.headers['Idempotency-Key'], key.value);
    expect(request.data, {
      'lines': [
        {
          'option_id': 31,
          'quantity': 2,
          'answers': {'7': 'P123'},
        },
        {
          'option_id': 40,
          'quantity': 1,
          'starts_on': '2027-01-10',
          'ends_on': '2027-01-12',
          'adults': 2,
          'kids': 1,
        },
      ],
    });
  });

  test('reads one booking, whatever its reference holds', () async {
    api.on('GET', 'bookings/BK%2F1', [bookingReply()]);
    expect((await repository.booking('BK/1')).status, BookingStatus.pending);
  });

  test('cancels, with a reason only when there is one', () async {
    api.on('POST', 'bookings/BK-1/cancel', [
      bookingReply({'status': 'cancelled'}),
    ]);

    final cancelled = await repository.cancel('BK-1', reason: '');
    await repository.cancel('BK-1', reason: 'Plans changed');

    expect(cancelled.status, BookingStatus.cancelled);
    final [first, second] = api.requestsTo('POST', 'bookings/BK-1/cancel');
    expect(first.data, anyOf(isNull, isEmpty));
    expect(second.data, {'reason': 'Plans changed'});
  });

  test('reads the payments', () async {
    api.on('GET', 'bookings/BK-1/payments', [
      FakeReply.json(200, {
        'data': [payment()],
      }),
    ]);
    expect(
      (await repository.payments('BK-1')).single.amount.amountMinor,
      40000,
    );
  });

  test('asks for all of the money back, or part of it', () async {
    api.on('POST', 'bookings/BK-1/refunds', [
      FakeReply.json(201, {'data': refund()}),
    ]);

    final asked = await repository.askRefund('BK-1', reason: 'Moved');
    await repository.askRefund('BK-1', reason: 'Moved', amountMinor: 5050);

    expect(asked.status, RefundStatus.requested);
    final [all, part] = api.requestsTo('POST', 'bookings/BK-1/refunds');
    expect(all.data, {'reason': 'Moved'});
    expect(part.data, {'reason': 'Moved', 'amount': 5050});
  });

  test("gives Stripe's page", () async {
    api.on('POST', 'bookings/BK-1/payment-link', [
      paymentLinkReply('https://invoice.stripe.com/i/acct_1/test_1?s=ap'),
    ]);
    expect(
      await repository.paymentLink('BK-1'),
      Uri.parse('https://invoice.stripe.com/i/acct_1/test_1?s=ap'),
    );
  });

  for (final url in [
    'http://invoice.stripe.com/i/1',
    'https://stripe.com.evil.ph/i/1',
    'https://evilstripe.com/i/1',
    'https://invoice.stripe.com@evil.ph/i/1',
    'https://user@invoice.stripe.com/i/1',
    'javascript:alert(1)',
    '/i/1',
  ]) {
    test('refuses $url, which is not a Stripe page', () async {
      api.on('POST', 'bookings/BK-1/payment-link', [paymentLinkReply(url)]);
      await expectLater(
        repository.paymentLink('BK-1'),
        throwsA(isA<UntrustedPaymentLink>()),
      );
    });
  }

  test('reviews a booking, and gives the listing it went to', () async {
    api.on('POST', 'bookings/BK-1/review', [
      const FakeReply.json(201, {
        'data': {
          'id': 9,
          'listing': {'slug': 'apo-island', 'name': 'Apo Island Day Trip'},
          'rating': 4,
          'title': 'Lovely day',
          'content': 'Turtles everywhere.',
          'created_at': '2026-12-12T04:00:00+00:00',
        },
      }),
    ]);

    expect(
      await repository.review(
        'BK-1',
        rating: 4,
        title: 'Lovely day',
        content: 'Turtles everywhere.',
      ),
      'apo-island',
    );
    await repository.review('BK-1', rating: 5, listing: 'apo-island');

    final sent = api.requestsTo('POST', 'bookings/BK-1/review');
    expect(sent.first.data, {
      'rating': 4,
      'title': 'Lovely day',
      'content': 'Turtles everywhere.',
    });
    expect(sent.last.data, {'rating': 5, 'listing': 'apo-island'});
  });
}
