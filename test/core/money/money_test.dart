import 'package:dgte_degrees/core/money/money.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fixtures.dart';

Money php(int minor, String formatted) =>
    Money(amountMinor: minor, currency: 'PHP', formatted: formatted);

void main() {
  test('money parses API.md example', () {
    final json = fixture('money.json')! as Map<String, Object?>;

    final money = Money.fromJson(json);

    expect(money.amountMinor, 129900);
    expect(money.currency, 'PHP');
    expect(money.formatted, '₱1,299.00');
    expect(money.toJson(), json);
  });

  test('money never uses doubles', () {
    // 0.10 + 0.20 is 0.30000000000000004 in doubles; in minor units it stays exact.
    final sum = php(10, '₱0.10') + php(20, '₱0.20');

    expect(sum.amountMinor, 30);
    expect(sum.currency, 'PHP');
    expect(sum.formatted, '₱0.30');
  });

  test('subtracting keeps the currency and formats the result', () {
    final rest = php(129900, '₱1,299.00') - php(9900, '₱99.00');

    expect(rest, php(120000, '₱1,200.00'));
  });

  test('multiplying gives the price of several', () {
    expect(php(49900, '₱499.00') * 3, php(149700, '₱1,497.00'));
    expect(php(49900, '₱499.00') * 0, php(0, '₱0.00'));
  });

  test('adding different currencies throws', () {
    const usd = Money(amountMinor: 100, currency: 'USD', formatted: r'$1.00');

    expect(() => php(100, '₱1.00') + usd, throwsArgumentError);
    expect(() => php(100, '₱1.00') - usd, throwsArgumentError);
  });

  test('a missing or mistyped field fails to parse', () {
    expect(
      () => Money.fromJson(const {
        'amount_minor': 1.5,
        'currency': 'PHP',
        'formatted': '₱0.02',
      }),
      throwsA(anything),
    );
    expect(
      () => Money.fromJson(const {'amount_minor': 100, 'currency': 'PHP'}),
      throwsA(anything),
    );
  });
}
