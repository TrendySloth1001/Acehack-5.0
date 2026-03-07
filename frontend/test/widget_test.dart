// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:acehack_frontend/main.dart';

void main() {
  testWidgets('App renders welcome page', (WidgetTester tester) async {
    await tester.pumpWidget(const AcehackApp());
    await tester
        .pumpAndSettle(); // Wait for all animations and routes to settle
    expect(find.text('Welcome to Acehack'), findsOneWidget);
    expect(find.text('Continue with Auth0'), findsOneWidget);
  });
}
