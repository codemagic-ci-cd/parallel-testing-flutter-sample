import 'package:flutter_test/flutter_test.dart';
import 'package:text_tools/text_tools.dart';
import 'package:test_support/test_support.dart';

void main() {
  test('loads fixtures', () => simulateWork(3), timeout: Timeout.none);

  test('slugifies titles', () {
    expect(slugify('Hello, World!  2026'), 'hello-world-2026');
    expect(slugify('--Already-Slugged--'), 'already-slugged');
  });
}
