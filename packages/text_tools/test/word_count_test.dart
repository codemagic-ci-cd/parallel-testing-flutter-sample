import 'package:flutter_test/flutter_test.dart';
import 'package:text_tools/text_tools.dart';
import 'package:test_support/test_support.dart';

void main() {
  test('loads fixtures', () => simulateWork(15), timeout: Timeout.none);

  test('counts words', () {
    expect(wordCount("It's a test, isn't it?"), 5);
  });

  test('counts words in other scripts', () {
    expect(wordCount('Dobar dan, kako ste?'), 4);
  });
}
