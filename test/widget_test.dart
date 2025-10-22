import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maxfinderapp/main.dart';

void main() {
  testWidgets('MaxFinderScreen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the initial UI is correct.
    expect(find.text('Enter numbers to find the maximum.'), findsOneWidget);

    // Enter numbers into the text field.
    await tester.enterText(find.byType(TextField), '1, 5, 2');

    // Tap the calculate button.
    await tester.tap(find.byType(ElevatedButton));
    await tester.pump(); // Rebuild the widget with the new state.
    await tester.pump(); // Rebuild the widget with the new state.

    // Verify that the result is displayed.
    expect(find.text('The maximum number is: 5'), findsOneWidget);
  });
}