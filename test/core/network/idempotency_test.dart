import 'package:dgte_degrees/core/network/idempotency.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('each new attempt gets a new uuid key', () {
    final a = IdempotencyKey.newAttempt();
    final b = IdempotencyKey.newAttempt();

    expect(a, isNot(b));
    expect(
      a.value,
      matches(
        RegExp(
          r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
        ),
      ),
    );
  });

  test('the same attempt keeps its key and header', () {
    final key = IdempotencyKey.newAttempt();

    expect(key.header, {'Idempotency-Key': key.value});
    expect(key.header, key.header);
  });
}
