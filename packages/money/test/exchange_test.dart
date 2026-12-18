import 'package:flutter_test/flutter_test.dart';
import 'package:money/money.dart';
import 'package:test_support/test_support.dart';

void main() {
  test('loads fixtures', () => simulateWork(18), timeout: Timeout.none);

  test('converts with an exchange rate', () {
    expect(Money(1000, 'EUR').convert(1.0837, 'USD'), Money(1084, 'USD'));
  });

  test('orders amounts', () {
    final sorted = [Money(300, 'EUR'), Money(100, 'EUR'), Money(200, 'EUR')]..sort();
    expect(sorted.first.cents, 100);
  });
}
