import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test_support/test_support.dart';
import 'package:ui_kit/ui_kit.dart';

void main() {
  test('loads fixtures', () => simulateWork(3), timeout: Timeout.none);

  testWidgets('hides the badge at zero', (tester) async {
    await tester.pumpWidget(wrap(const CountBadge(count: 0)));
    expect(find.byType(Text), findsNothing);
  });

  testWidgets('caps large counts', (tester) async {
    await tester.pumpWidget(wrap(const CountBadge(count: 120)));
    expect(find.text('99+'), findsOneWidget);
  });
}

Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: Center(child: child)));
