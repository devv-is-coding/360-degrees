/// The API gave a payment page that is not Stripe's, so the app will not open it.
class UntrustedPaymentLink implements Exception {
  const UntrustedPaymentLink(this.host);

  /// Where it leads. The rest of the link opens the customer's invoice, so it is left out.
  final String host;

  @override
  String toString() => 'UntrustedPaymentLink: $host';
}
