import 'package:flutter/foundation.dart';

/// Why an API call failed. [ApiClient](api_client.dart) throws nothing else, so a screen can
/// `switch` over every case.
///
/// [message] is the server's text, written for the customer, for every failure the server
/// answered ([ApiRefusal], [ApiValidation], [ApiUnauthenticated], [ApiFeatureNotInPlan],
/// [ApiReadOnly], [ApiRateLimited], [ApiUnavailable]): show it as it is, and match on the
/// type or `code`, never on the text. For [ApiNetworkFailure] and [ApiUnexpected] there is no
/// server text: [message] is a diagnostic for logs, and the screen shows its own localized
/// text instead.
///
/// The cases are one sealed family, so they share this file.
@immutable
sealed class ApiFailure implements Exception {
  const ApiFailure(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

/// A refusal with a `code` the app has no special handling for, such as
/// `account_inactive` or `option_unavailable`. [extra] holds the other keys inside `error`
/// (for example `requested` and `available`, or `missing`).
final class ApiRefusal extends ApiFailure {
  const ApiRefusal({
    required this.status,
    required this.code,
    required String message,
    this.extra = const {},
  }) : super(message);

  final int status;
  final String code;
  final Map<String, Object?> extra;

  @override
  String toString() => 'ApiRefusal($status $code): $message';
}

/// `422` with `errors`: field errors to show beside each field, keyed by field name.
final class ApiValidation extends ApiFailure {
  const ApiValidation({required String message, required this.fieldErrors})
    : super(message);

  final Map<String, List<String>> fieldErrors;
}

/// `401 unauthenticated`: the token no longer works. The session must be wiped.
final class ApiUnauthenticated extends ApiFailure {
  const ApiUnauthenticated(super.message);
}

/// `403 feature_not_in_plan`: the agency's plan lacks [feature] (its `snake_case` name).
final class ApiFeatureNotInPlan extends ApiFailure {
  const ApiFeatureNotInPlan({required this.feature, required String message})
    : super(message);

  final String feature;
}

/// `403 agency_read_only`: the agency is paused, suspended or closed; reading only.
final class ApiReadOnly extends ApiFailure {
  const ApiReadOnly(super.message);
}

/// `429`: wait [retryAfter] before trying again.
final class ApiRateLimited extends ApiFailure {
  const ApiRateLimited({required this.retryAfter, required String message})
    : super(message);

  final Duration retryAfter;
}

/// `503`: a service the API needs is down for a moment ([code] says which). Try again shortly.
final class ApiUnavailable extends ApiFailure {
  const ApiUnavailable({required this.code, required String message})
    : super(message);

  final String code;
}

/// No answer: no connection, or a timeout.
final class ApiNetworkFailure extends ApiFailure {
  const ApiNetworkFailure(super.message);
}

/// An answer the app cannot read (not JSON, an unknown shape, a body that fails to decode),
/// or a failure with no answer that is not a network one. [status] is null without an answer.
final class ApiUnexpected extends ApiFailure {
  const ApiUnexpected({required this.status, required String message})
    : super(message);

  final int? status;

  @override
  String toString() => 'ApiUnexpected(${status ?? 'no status'}): $message';
}
