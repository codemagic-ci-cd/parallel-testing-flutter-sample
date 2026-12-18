import 'package:flutter_test/flutter_test.dart';
import 'package:validators/validators.dart';
import 'package:test_support/test_support.dart';

void main() {
  test('loads fixtures', () => simulateWork(9), timeout: Timeout.none);

  test('accepts valid addresses', () {
    expect(isValidEmail('dev+ci@example.com'), isTrue);
  });

  test('rejects invalid addresses', () {
    expect(isValidEmail('dev@localhost'), isFalse);
    expect(isValidEmail('not an email'), isFalse);
  });
}
