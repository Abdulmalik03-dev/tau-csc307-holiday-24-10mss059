import 'package:flutter_test/flutter_test.dart';
import 'package:app1_profile_card/main.dart';

void main() {
  testWidgets('Student Digital ID profile loads correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(const StudentApp());

    // Verify student information
    expect(find.text('STUDENT DIGITAL ID'), findsOneWidget);
    expect(find.text('Salihu Abdulmalik Shiru'), findsOneWidget);
    expect(find.text('Software Engineering'), findsOneWidget);
    expect(find.text('24/10MSS059'), findsOneWidget);
    expect(find.text('Academic Information'), findsOneWidget);
    expect(find.text('Contact Information'), findsOneWidget);
    expect(find.text('About Me'), findsOneWidget);
  });
}