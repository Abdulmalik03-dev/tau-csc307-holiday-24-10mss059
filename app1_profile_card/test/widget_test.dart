import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app1_profile_card/main.dart';

void main() {
  // Test 1: Student profile
  testWidgets('Student Digital ID profile loads correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(const StudentApp());

    expect(find.text('STUDENT DIGITAL ID'), findsOneWidget);
    expect(find.text('Salihu Abdulmalik Shiru'), findsOneWidget);
    expect(find.text('Software Engineering'), findsOneWidget);
    expect(find.text('24/10MSS059'), findsOneWidget);
    expect(find.text('Academic Information'), findsOneWidget);
    expect(find.text('Contact Information'), findsOneWidget);
    expect(find.text('About Me'), findsOneWidget);
  });

  // Test 2: Dark mode
  testWidgets('Dark mode switch works correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(const StudentApp());

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.light,
    );

    await tester.tap(find.byType(Switch));
    await tester.pump();

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
  });
}