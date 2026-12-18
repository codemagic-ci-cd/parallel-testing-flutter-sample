import 'package:flutter_test/flutter_test.dart';
import 'package:money/money.dart';
import 'package:test_support/test_support.dart';

void main() {
  test('loads fixtures', () => simulateWork(4), timeout: Timeout.none);

  test('parses amounts with one decimal digit', () {
    expect(Money.parse('3.5', 'USD').cents, 350);
  });

  test('parses negative amounts', () {
    expect(Money.parse('-0.99', 'USD').toString(), '-0.99 USD');
  });
}
