import 'package:flutter_test/flutter_test.dart';
import 'package:money/money.dart';
import 'package:test_support/test_support.dart';

void main() {
  test('loads fixtures', () => simulateWork(12), timeout: Timeout.none);

  test('adds and subtracts in the same currency', () {
    final a = Money.parse('10.50', 'EUR');
    final b = Money.parse('2.25', 'EUR');
    expect((a + b).cents, 1275);
    expect((a - b).toString(), '8.25 EUR');
  });

  test('rejects mixed currencies', () {
    expect(() => Money(100, 'EUR') + Money(100, 'USD'), throwsArgumentError);
  });
}
