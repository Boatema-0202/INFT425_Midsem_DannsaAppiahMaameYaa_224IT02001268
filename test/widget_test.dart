import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:midsem_exam/screens/login_screen.dart';

void main() {
  testWidgets('LoginScreen renders within a MaterialApp', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    expect(find.text('Login'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Sign in'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Profile'), findsOneWidget);
  });
}
