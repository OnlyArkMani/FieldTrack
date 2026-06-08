// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fieldtrack/shared/widgets/status_chip.dart';
import 'package:fieldtrack/core/constants/app_colors.dart';

void main() {
  testWidgets('StatusChip renders active status correctly', (WidgetTester tester) async {
    // Build the widget tree
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: StatusChip(
            status: EmployeeStatus.active,
            showPulse: false,
          ),
        ),
      ),
    );

    // Verify that the status text is found
    expect(find.text('Active'), findsOneWidget);
  });
}


