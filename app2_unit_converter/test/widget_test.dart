import 'package:flutter_test/flutter_test.dart';
import 'package:app2_unit_converter/main.dart';

void main() {
  testWidgets('Smart Calculator displays both tabs', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('CGPA Calculator'), findsOneWidget);
  });

  testWidgets('CGPA Calculator tab opens', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('CGPA Calculator'));
    await tester.pumpAndSettle();

    expect(find.text('Course Name'), findsOneWidget);
  });
}