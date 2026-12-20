// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jawa/main.dart';

void main() {
  testWidgets('SakuWarung home screen renders and opens add dialog', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SakuWarung());

    // Verify initial header logo, total debt, and seeded customers are displayed.
    expect(find.bySemanticsLabel('SakuWarung'), findsOneWidget);
    expect(find.text('Rp 1.050.000'), findsOneWidget);
    expect(find.text('Agil'), findsOneWidget);

    // Tap the '+' icon and trigger the dialog.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // Verify the Add Kasbon dialog is displayed.
    expect(find.text('Tambah Kasbon'), findsOneWidget);
  });
}
