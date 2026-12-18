import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test_support/test_support.dart';
import 'package:ui_kit/ui_kit.dart';

void main() {
  test('loads fixtures', () => simulateWork(4), timeout: Timeout.none);

  testWidgets('reports the tapped star', (tester) async {
    int? rated;
    await tester.pumpWidget(wrap(StarRating(value: 2, onChanged: (v) => rated = v)));
    await tester.tap(find.byKey(const Key('star-3')));
    expect(rated, 4);
  });

  testWidgets('renders filled and empty stars', (tester) async {
    await tester.pumpWidget(wrap(const StarRating(value: 3)));
    expect(find.byIcon(Icons.star), findsNWidgets(3));
    expect(find.byIcon(Icons.star_border), findsNWidgets(2));
  });
}

Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: Center(child: child)));
