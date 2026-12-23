import 'package:dgte_degrees/core/network/api_failure.dart';
import 'package:flutter/foundation.dart';

/// How far paying on Stripe's page has come.
enum PayStep {
  idle,

  /// Asking for the page.
  opening,

  /// The page is open in the browser.
  away,

  /// Back from it, waiting for the payment to count.
  checking,

  /// It counted.
  arrived,

  /// It has not counted yet.
  late,
}

/// Paying a booking: the [step], and why the page did not open when it did not.
@immutable
class PayState {
  const PayState(this.step, {this.failure, this.pageFailed = false});

  final PayStep step;
  final ApiFailure? failure;

  /// Whether there was a page, but it could not or must not be opened.
  final bool pageFailed;
}
