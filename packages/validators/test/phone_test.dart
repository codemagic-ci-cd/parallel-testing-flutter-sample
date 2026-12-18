import 'package:flutter_test/flutter_test.dart';
import 'package:validators/validators.dart';
import 'package:test_support/test_support.dart';

void main() {
  test('loads fixtures', () => simulateWork(4), timeout: Timeout.none);

  test('accepts E.164 numbers', () {
    expect(isValidPhone('+385 91 123 4567'), isTrue);
  });

  test('rejects local numbers', () {
    expect(isValidPhone('091 123 4567'), isFalse);
  });
}
