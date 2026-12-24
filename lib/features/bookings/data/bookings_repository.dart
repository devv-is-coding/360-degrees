import 'package:dgte_degrees/core/network/api_client.dart';
import 'package:dgte_degrees/core/network/api_page.dart';
import 'package:dgte_degrees/core/network/idempotency.dart';
import 'package:dgte_degrees/features/bookings/data/booking.dart';
import 'package:dgte_degrees/features/bookings/data/booking_line_request.dart';
import 'package:dgte_degrees/features/bookings/data/booking_payment.dart';
import 'package:dgte_degrees/features/bookings/data/booking_refund.dart';
import 'package:dgte_degrees/features/bookings/data/untrusted_payment_link.dart';

/// The signed-in customer's bookings, payments and refunds (docs/API.md, *Bookings*).
class BookingsRepository {
  BookingsRepository(this._api);

  final ApiClient _api;

  /// Books [lines]. The same [key] again gives the booking it made, so a retry never books
  /// twice.
  Future<Booking> book(List<BookingLineRequest> lines, IdempotencyKey key) =>
      _api.post(
        'bookings',
        headers: key.header,
        body: {
          'lines': [for (final line in lines) line.toJson()],
        },
        decode: _booking,
      );

  /// The bookings, newest first.
  Future<ApiPage<Booking>> bookings() =>
      _api.getPage('bookings', item: Booking.fromJson);

  /// The bookings after those, from a page's [ApiPage.next].
  Future<ApiPage<Booking>> more(Uri next) =>
      _api.getPage('$next', item: Booking.fromJson);

  Future<Booking> booking(String reference) =>
      _api.get(_path(reference), decode: _booking);

  /// Cancels it; an empty [reason] is left out. Money paid is not returned by this.
  Future<Booking> cancel(String reference, {String reason = ''}) => _api.post(
    '${_path(reference)}/cancel',
    body: {if (reason.isNotEmpty) 'reason': reason},
    decode: _booking,
  );

  /// The payments, oldest first.
  Future<List<BookingPayment>> payments(String reference) => _api.get(
    '${_path(reference)}/payments',
    decode: (data) => [
      for (final payment in data! as List<Object?>)
        BookingPayment.fromJson(payment! as Map<String, Object?>),
    ],
  );

  /// Stripe's own page for the balance. Throws [UntrustedPaymentLink] for any other page: the
  /// customer is about to type a card number there.
  Future<Uri> paymentLink(String reference) async {
    final url = await _api.post(
      '${_path(reference)}/payment-link',
      decode: (data) =>
          Uri.parse((data! as Map<String, Object?>)['url']! as String),
    );
    final isStripe =
        url.host == 'stripe.com' || url.host.endsWith('.stripe.com');
    if (!url.isScheme('https') || !isStripe || url.userInfo.isNotEmpty) {
      throw UntrustedPaymentLink(url.host);
    }
    return url;
  }

  /// Asks for [amountMinor] back, or for all that can be when null.
  Future<BookingRefund> askRefund(
    String reference, {
    required String reason,
    int? amountMinor,
  }) => _api.post(
    '${_path(reference)}/refunds',
    body: {'reason': reason, 'amount': ?amountMinor},
    decode: (data) => BookingRefund.fromJson(data! as Map<String, Object?>),
  );

  /// Reviews what it was for, once; empty words are left out. A booking for several listings
  /// needs the slug of the [listing] reviewed. Gives the slug the review went to.
  Future<String> review(
    String reference, {
    required int rating,
    String? listing,
    String title = '',
    String content = '',
  }) => _api.post(
    '${_path(reference)}/review',
    body: {
      'rating': rating,
      'listing': ?listing,
      if (title.isNotEmpty) 'title': title,
      if (content.isNotEmpty) 'content': content,
    },
    decode: (data) {
      final review = data! as Map<String, Object?>;
      return (review['listing']! as Map<String, Object?>)['slug']! as String;
    },
  );

  static Booking _booking(Object? data) =>
      Booking.fromJson(data! as Map<String, Object?>);

  static String _path(String reference) =>
      'bookings/${Uri.encodeComponent(reference)}';
}
