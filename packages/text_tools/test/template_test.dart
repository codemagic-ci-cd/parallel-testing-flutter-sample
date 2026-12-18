import 'package:flutter_test/flutter_test.dart';
import 'package:text_tools/text_tools.dart';
import 'package:test_support/test_support.dart';

void main() {
  test('loads fixtures', () => simulateWork(7), timeout: Timeout.none);

  test('fills placeholders', () {
    expect(fillTemplate('Shard {index} of {total}', {'index': 1, 'total': 3}), 'Shard 1 of 3');
  });

  test('reports missing values', () {
    expect(() => fillTemplate('{missing}', {}), throwsArgumentError);
  });
}
