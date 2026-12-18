import 'package:flutter_test/flutter_test.dart';
import 'package:validators/validators.dart';
import 'package:test_support/test_support.dart';

void main() {
  test('loads fixtures', () => simulateWork(20), timeout: Timeout.none);

  test('accepts a valid IBAN', () {
    expect(isValidIban('HR12 1001 0051 8630 0016 0'), isTrue);
    expect(isValidIban('GB82 WEST 1234 5698 7654 32'), isTrue);
  });

  test('rejects a wrong checksum', () {
    expect(isValidIban('GB82 WEST 1234 5698 7654 33'), isFalse);
  });

  // Fails only when FAIL_ONE_TEST=true, to exercise failure reporting.
  test('deliberate failure for fan-in testing', () {
    expect(failOneTest, isFalse, reason: 'FAIL_ONE_TEST is set');
  });
}
