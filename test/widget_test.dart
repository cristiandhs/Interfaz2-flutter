// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:interfaces2/main.dart';

void main() {
  testWidgets('Dashboard renders key sections', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.textContaining('Hola'), findsOneWidget);
    expect(find.text("Today's Summary"), findsOneWidget);
    expect(find.text('Recent Patients'), findsOneWidget);

    expect(find.text('Luna'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Max'),
      250,
      scrollable: find.byType(Scrollable),
    );
    expect(find.text('Max'), findsOneWidget);

    // Basic scroll sanity check (should still find sections after a drag).
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(find.text('Recent Patients'), findsOneWidget);
  });
}
