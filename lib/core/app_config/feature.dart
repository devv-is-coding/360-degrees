/// A plan feature the app gates a screen on (docs/API.md, *Plan features*). The API's other
/// features (staff ones such as `team`) are not the app's business and are dropped when read.
enum Feature {
  catalog('catalog'),
  inventory('inventory'),
  bookings('bookings'),
  brandedApp('branded_app'),
  notifications('notifications'),
  qrCheckIn('qr_check_in'),
  stripePayments('stripe_payments'),
  itineraryMap('itinerary_map'),
  reviews('reviews'),
  chat('chat');

  const Feature(this.apiName);

  /// The name the API uses, as in `app-config`'s `features` and `error.feature`.
  final String apiName;

  /// The feature named [apiName], or null for one the app does not know.
  static Feature? fromApiName(Object? apiName) {
    for (final feature in values) {
      if (feature.apiName == apiName) return feature;
    }
    return null;
  }
}
