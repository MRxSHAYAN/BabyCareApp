import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:babycare/app/app.dart';

void main() {
  testWidgets('App launches and shows splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const TheBabyCare());

    // The splash screen is the first widget — a Scaffold should be present.
    expect(find.byType(Scaffold), findsOneWidget);

    // Advance time past the splash timer (2200 ms) and settle navigation.
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();
  });
}
