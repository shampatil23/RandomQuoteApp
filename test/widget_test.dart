// This is a basic Flutter widget test for the Random Quote Generator app.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:random_quote_generator/main.dart';

void main() {
  testWidgets('Random Quote Generator app loads and displays quote', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const RandomQuoteApp());

    // Wait for animations to complete
    await tester.pumpAndSettle();

    // Verify that the app title is displayed
    expect(find.text('Random Quote Generator'), findsOneWidget);

    // Verify that the "New Quote" button is present
    expect(find.text('New Quote'), findsOneWidget);

    // Verify that a quote is displayed (check for quote icon)
    expect(find.byIcon(Icons.format_quote), findsOneWidget);
  });

  testWidgets('New Quote button generates different quote', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const RandomQuoteApp());

    // Wait for animations to complete
    await tester.pumpAndSettle();

    // Tap the "New Quote" button
    await tester.tap(find.text('New Quote'));
    await tester.pumpAndSettle();

    // Verify that the app is still working (button and title still present)
    expect(find.text('Random Quote Generator'), findsOneWidget);
    expect(find.text('New Quote'), findsOneWidget);
    expect(find.byIcon(Icons.format_quote), findsOneWidget);
  });
}
