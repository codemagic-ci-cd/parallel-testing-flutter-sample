import 'package:flutter_test/flutter_test.dart';
import 'package:money/money.dart';
import 'package:test_support/test_support.dart';

void main() {
  test('loads fixtures', () => simulateWork(8), timeout: Timeout.none);

  test('rounds half away from zero', () {
    expect(roundHalfAwayFromZero(2.5), 3);
    expect(roundHalfAwayFromZero(-2.5), -3);
    expect(roundHalfAwayFromZero(2.4), 2);
  });

  test('allocates without losing cents', () {
    final parts = Money(1000, 'EUR').allocate(3);
    expect(parts.map((m) => m.cents), [334, 333, 333]);
    expect(parts.fold<int>(0, (sum, m) => sum + m.cents), 1000);
  });
}
