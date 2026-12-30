
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app2_unit_converter/main.dart';

void main() {
  testWidgets('Smart Calculator displays both tabs', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('CGPA Calculator'), findsWidgets);
  });

  testWidgets('CGPA Calculator tab opens', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('CGPA Calculator'));
    await tester.pumpAndSettle();

    expect(find.text('Course Name'), findsOneWidget);
  });

  testWidgets('Adding a course calculates GPA correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('CGPA Calculator'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'CSC 301');
    await tester.enterText(find.byType(TextField).at(1), '3');

    await tester.tap(find.text('Add Course'));
    await tester.pumpAndSettle();

    expect(find.text('CSC 301'), findsOneWidget);
    expect(find.text('5.00'), findsOneWidget);
    expect(find.text('Total Credit Units: 3'), findsOneWidget);
  });

  testWidgets('Removing a course updates GPA', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('CGPA Calculator'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'CSC 301');
    await tester.enterText(find.byType(TextField).at(1), '3');

    await tester.tap(find.text('Add Course'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();
    await tester.pumpAndSettle();

    expect(find.text('CSC 301'), findsNothing);
    expect(find.text('0.00'), findsOneWidget);
    expect(find.text('Total Credit Units: 0'), findsOneWidget);
  });
}

