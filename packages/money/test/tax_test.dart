import 'package:flutter_test/flutter_test.dart';
import 'package:money/money.dart';
import 'package:test_support/test_support.dart';

void main() {
  test('loads fixtures', () => simulateWork(6), timeout: Timeout.none);

  test('adds tax', () {
    expect(Money(1000, 'EUR').withTax(0.25).cents, 1250);
  });

  test('multiplies with rounding', () {
    expect(Money(333, 'EUR').times(1.5).cents, 500);
  });
}
