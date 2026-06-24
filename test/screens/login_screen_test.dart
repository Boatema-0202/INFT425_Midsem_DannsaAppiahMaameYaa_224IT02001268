import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:midsem_exam/screens/login_screen.dart';

void main() {
  Widget buildTestWidget() {
    return const MaterialApp(home: LoginScreen());
  }

  group('LoginScreen', () {
    testWidgets('renders the AppBar with title "Login"', (tester) async {
      await tester.pumpWidget(buildTestWidget());

      expect(find.text('Login'), findsOneWidget);
    });

    testWidgets('renders email and password text fields', (tester) async {
      await tester.pumpWidget(buildTestWidget());

      expect(find.widgetWithText(TextField, 'Email'), findsOneWidget);
      expect(find.widgetWithText(TextField, 'Password'), findsOneWidget);
    });

    testWidgets('renders Sign in button', (tester) async {
      await tester.pumpWidget(buildTestWidget());

      expect(find.widgetWithText(ElevatedButton, 'Sign in'), findsOneWidget);
    });

    testWidgets('renders Profile button', (tester) async {
      await tester.pumpWidget(buildTestWidget());

      expect(find.widgetWithText(TextButton, 'Profile'), findsOneWidget);
    });

    testWidgets('can enter email text', (tester) async {
      await tester.pumpWidget(buildTestWidget());

      final emailField = find.widgetWithText(TextField, 'Email');
      await tester.enterText(emailField, 'test@example.com');

      expect(find.text('test@example.com'), findsOneWidget);
    });

    testWidgets('can enter password text', (tester) async {
      await tester.pumpWidget(buildTestWidget());

      final passwordField = find.widgetWithText(TextField, 'Password');
      await tester.enterText(passwordField, 'secret123');

      expect(find.text('secret123'), findsOneWidget);
    });

    testWidgets('password field obscures text', (tester) async {
      await tester.pumpWidget(buildTestWidget());

      final textFieldFinder = find.widgetWithText(TextField, 'Password');
      final textField = tester.widget<TextField>(textFieldFinder);

      expect(textField.obscureText, isTrue);
    });

    testWidgets('email field uses email keyboard type', (tester) async {
      await tester.pumpWidget(buildTestWidget());

      final textFieldFinder = find.widgetWithText(TextField, 'Email');
      final textField = tester.widget<TextField>(textFieldFinder);

      expect(textField.keyboardType, TextInputType.emailAddress);
    });

    testWidgets('tapping Sign in shows a SnackBar', (tester) async {
      await tester.pumpWidget(buildTestWidget());

      final emailField = find.widgetWithText(TextField, 'Email');
      await tester.enterText(emailField, 'user@test.com');

      await tester.tap(find.widgetWithText(ElevatedButton, 'Sign in'));
      await tester.pump();

      expect(find.text('Signed in as user@test.com'), findsOneWidget);
    });

    testWidgets('tapping Profile navigates to ProfileScreen', (tester) async {
      await tester.pumpWidget(buildTestWidget());

      await tester.tap(find.widgetWithText(TextButton, 'Profile'));
      await tester.pumpAndSettle();

      expect(find.text('Profile'), findsOneWidget);
      expect(find.text('Maame Yaa'), findsOneWidget);
    });
  });
}
