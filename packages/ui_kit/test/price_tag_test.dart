import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test_support/test_support.dart';
import 'package:ui_kit/ui_kit.dart';

void main() {
  test('loads fixtures', () => simulateWork(2), timeout: Timeout.none);

  testWidgets('shows the sale icon', (tester) async {
    await tester.pumpWidget(wrap(const PriceTag(label: '9.99 EUR', onSale: true)));
    expect(find.byKey(const Key('sale-icon')), findsOneWidget);
    expect(find.text('9.99 EUR'), findsOneWidget);
  });
}

Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: Center(child: child)));
