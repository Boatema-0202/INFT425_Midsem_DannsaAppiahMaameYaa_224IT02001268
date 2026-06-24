import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:midsem_exam/models/students.dart';
import 'package:midsem_exam/screens/profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Widget buildTestWidget({required Student student}) {
    return MaterialApp(home: ProfileScreen(student: student));
  }

  Student createStudent({
    String name = 'Maame Yaa',
    String studentID = '224IT02001268',
    String programme = 'INFT',
    int level = 200,
  }) {
    return Student(
      name: name,
      studentID: studentID,
      programme: programme,
      level: level,
    );
  }

  group('ProfileScreen', () {
    testWidgets('renders AppBar with title "Profile"', (tester) async {
      await tester.pumpWidget(buildTestWidget(student: createStudent()));

      expect(find.text('Profile'), findsOneWidget);
    });

    testWidgets('displays student name', (tester) async {
      await tester.pumpWidget(buildTestWidget(student: createStudent()));

      expect(find.text('Maame Yaa'), findsOneWidget);
    });

    testWidgets('displays student ID', (tester) async {
      await tester.pumpWidget(buildTestWidget(student: createStudent()));

      expect(find.text('ID: 224IT02001268'), findsOneWidget);
    });

    testWidgets('displays programme', (tester) async {
      await tester.pumpWidget(buildTestWidget(student: createStudent()));

      expect(find.text('Programme: INFT'), findsOneWidget);
    });

    testWidgets('displays level', (tester) async {
      await tester.pumpWidget(buildTestWidget(student: createStudent()));

      expect(find.text('Level: 200'), findsOneWidget);
    });

    testWidgets('displays initial letter in CircleAvatar', (tester) async {
      await tester.pumpWidget(buildTestWidget(student: createStudent()));

      expect(find.text('M'), findsOneWidget);
      expect(find.byType(CircleAvatar), findsOneWidget);
    });

    testWidgets('shows "?" for empty name initial', (tester) async {
      await tester.pumpWidget(
        buildTestWidget(student: createStudent(name: '')),
      );

      expect(find.text('?'), findsOneWidget);
    });

    testWidgets('shows uppercased first letter for lowercase name',
        (tester) async {
      await tester.pumpWidget(
        buildTestWidget(student: createStudent(name: 'john')),
      );

      expect(find.text('J'), findsOneWidget);
    });

    testWidgets('trims whitespace from name for initial', (tester) async {
      await tester.pumpWidget(
        buildTestWidget(student: createStudent(name: '  Alice')),
      );

      expect(find.text('A'), findsOneWidget);
    });

    testWidgets('shows "?" for whitespace-only name', (tester) async {
      await tester.pumpWidget(
        buildTestWidget(student: createStudent(name: '   ')),
      );

      expect(find.text('?'), findsOneWidget);
    });

    testWidgets('renders View Tasks button', (tester) async {
      await tester.pumpWidget(buildTestWidget(student: createStudent()));

      expect(
        find.widgetWithText(ElevatedButton, 'View Tasks'),
        findsOneWidget,
      );
    });

    testWidgets('renders Edit profile button', (tester) async {
      await tester.pumpWidget(buildTestWidget(student: createStudent()));

      expect(
        find.widgetWithText(ElevatedButton, 'Edit profile'),
        findsOneWidget,
      );
    });

    testWidgets('tapping View Tasks navigates to ProfileTaskListScreen',
        (tester) async {
      SharedPreferences.setMockInitialValues({});

      await tester.pumpWidget(buildTestWidget(student: createStudent()));

      await tester.tap(find.widgetWithText(ElevatedButton, 'View Tasks'));
      await tester.pumpAndSettle();

      expect(find.text('Task List'), findsOneWidget);
    });

    testWidgets('displays different student data correctly', (tester) async {
      final student = createStudent(
        name: 'Kofi Mensah',
        studentID: '223CS0012345',
        programme: 'CS',
        level: 300,
      );

      await tester.pumpWidget(buildTestWidget(student: student));

      expect(find.text('Kofi Mensah'), findsOneWidget);
      expect(find.text('ID: 223CS0012345'), findsOneWidget);
      expect(find.text('Programme: CS'), findsOneWidget);
      expect(find.text('Level: 300'), findsOneWidget);
      expect(find.text('K'), findsOneWidget);
    });
  });
}
