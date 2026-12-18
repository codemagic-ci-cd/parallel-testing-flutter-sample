import 'package:flutter_test/flutter_test.dart';
import 'package:text_tools/text_tools.dart';
import 'package:test_support/test_support.dart';

void main() {
  test('loads fixtures', () => simulateWork(5), timeout: Timeout.none);

  test('converts to title case', () {
    expect(toTitleCase('fan OUT  fan in'), 'Fan Out Fan In');
  });

  test('converts to snake case', () {
    expect(toSnakeCase('shardIndex total-count'), 'shard_index_total_count');
  });
}
