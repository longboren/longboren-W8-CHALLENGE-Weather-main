// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:w8_weather/main.dart';

void main() {
  testWidgets('DiscountCard toggles discount and updates price', (
    WidgetTester tester,
  ) async {
    // Build the app.
    await tester.pumpWidget(const MyApp());

    // Allow the widget tree to settle.
    await tester.pumpAndSettle();

    // The first DiscountCard has initial price 500.
    expect(find.text('\$ 500'), findsOneWidget);
    expect(find.text('No Discount'), findsOneWidget);

    // Tap the first ElevatedButton (apply discount).
    final firstButton = find.byType(ElevatedButton).first;
    await tester.tap(firstButton);
    await tester.pumpAndSettle();

    // After applying 25% discount, price should be 375 and label should update.
    expect(find.text('\$ 375'), findsOneWidget);
    expect(find.text('Discount!'), findsWidgets);
  });
}
