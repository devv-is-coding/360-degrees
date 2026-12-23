import 'dart:math' as math;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';

part 'money.freezed.dart';
part 'money.g.dart';

/// An amount of money, as the API sends it (docs/API.md, *Money*).
///
/// Compute only with [amountMinor], an exact integer in the currency's minor unit; show
/// [formatted]. A sum or difference has no server text, so its [formatted] is made here
/// with `intl` in intl's default locale (en_US: the app is English-only for now).
@freezed
abstract class Money with _$Money {
  const factory Money({
    // json_serializable reads an int as `(v as num).toInt()`, which would turn 1.5 into 1.
    @JsonKey(fromJson: _exactInt) required int amountMinor,
    required String currency,
    required String formatted,
  }) = _Money;

  const Money._();

  factory Money.fromJson(Map<String, Object?> json) => _$MoneyFromJson(json);

  /// Money made by the app (a sum or difference), formatted with `intl`.
  factory Money.ofMinor(int amountMinor, String currency) => Money(
    amountMinor: amountMinor,
    currency: currency,
    formatted: _format(amountMinor, currency),
  );

  /// Throws [ArgumentError] when the currencies differ.
  Money operator +(Money other) =>
      Money.ofMinor(amountMinor + _same(other).amountMinor, currency);

  /// Throws [ArgumentError] when the currencies differ.
  Money operator -(Money other) =>
      Money.ofMinor(amountMinor - _same(other).amountMinor, currency);

  /// The price of [count] of these.
  Money operator *(int count) => Money.ofMinor(amountMinor * count, currency);

  Money _same(Money other) {
    if (other.currency != currency) {
      throw ArgumentError.value(
        other.currency,
        'other.currency',
        'cannot combine with $currency',
      );
    }
    return other;
  }

  static String _format(int amountMinor, String currency) {
    final format = NumberFormat.simpleCurrency(name: currency);
    // For display only: the double never feeds a computation.
    return format.format(amountMinor / math.pow(10, format.decimalDigits ?? 2));
  }
}

// Top level, not static: freezed copies the annotation into its generated class.
int _exactInt(Object? json) {
  if (json is int) return json;
  throw FormatException('amount_minor must be a whole number', json);
}
