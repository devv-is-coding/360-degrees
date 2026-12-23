import 'package:dgte_degrees/core/money/parse_amount.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reads pesos and centavos exactly', () {
    expect(parseAmount('500', 'PHP'), 50000);
    expect(parseAmount('500.5', 'PHP'), 50050);
    expect(parseAmount(' 1,500.50 ', 'PHP'), 150050);
    expect(parseAmount('0.29', 'PHP'), 29);
    expect(parseAmount('12.', 'PHP'), 1200);
  });

  test('a comma may group thousands, or stand for the point', () {
    expect(parseAmount('1,234,567', 'PHP'), 123456700);
    expect(parseAmount('500,50', 'PHP'), 50050);
    expect(parseAmount('1,5', 'PHP'), 150);
    for (final text in ['1,50,0', '1,5000', '1,5.0', ',5', '1500,500']) {
      expect(parseAmount(text, 'PHP'), isNull, reason: text);
    }
    expect(parseAmount('500,5', 'JPY'), isNull);
  });

  test("goes by the currency's own minor unit", () {
    expect(parseAmount('500', 'JPY'), 500);
    expect(parseAmount('500.5', 'JPY'), isNull);
  });

  test('refuses anything else', () {
    for (final text in ['', 'ten', '-5', '1.234', '1.2.3', '.', '1e3']) {
      expect(parseAmount(text, 'PHP'), isNull, reason: text);
    }
  });
}
