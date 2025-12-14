// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Adds an expense and shows it in the list', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Budget & Expense Manager'), findsWidgets);
    expect(find.text('Add Expense'), findsOneWidget);

    await tester.tap(find.text('Add Expense'));
    await tester.pumpAndSettle();

    expect(find.text('Add expense'), findsOneWidget);

    await tester.enterText(find.bySemanticsLabel('Amount'), '25.50');
    await tester.enterText(find.bySemanticsLabel('Note'), 'Test expense');

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Test expense'), findsOneWidget);
    expect(find.textContaining('\$25.50'), findsOneWidget);
  });
}
