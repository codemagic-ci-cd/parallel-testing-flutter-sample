import 'package:flutter_test/flutter_test.dart';
import 'package:validators/validators.dart';
import 'package:test_support/test_support.dart';

void main() {
  test('loads fixtures', () => simulateWork(14), timeout: Timeout.none);

  test('accepts a strong password', () {
    expect(passwordProblems('CorrectHorse42Battery'), isEmpty);
  });

  test('explains weak passwords', () {
    expect(passwordProblems('short'), contains('at least 12 characters'));
  });
}
