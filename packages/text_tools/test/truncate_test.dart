import 'package:flutter_test/flutter_test.dart';
import 'package:text_tools/text_tools.dart';
import 'package:test_support/test_support.dart';

void main() {
  test('loads fixtures', () => simulateWork(10), timeout: Timeout.none);

  test('keeps short strings', () {
    expect(truncate('short', 10), 'short');
  });

  test('truncates with an ellipsis', () {
    expect(truncate('A longer sentence', 8), 'A longe…');
  });
}
