import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:midsem_exam/screens/profile_task_list_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Widget buildTestWidget() {
    return const MaterialApp(home: ProfileTaskListScreen());
  }

  group('ProfileTaskListScreen', () {
    testWidgets('renders AppBar with title "Task List"', (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      expect(find.text('Task List'), findsOneWidget);
    });

    testWidgets('displays default tasks when no saved data', (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      expect(find.text('Read Chapter 4'), findsOneWidget);
      expect(find.text('INFT425'), findsOneWidget);
      expect(find.text('Submit lab report'), findsOneWidget);
      expect(find.text('CS101'), findsOneWidget);
      expect(find.text('Prepare presentation'), findsOneWidget);
      expect(find.text('ENG205'), findsOneWidget);
    });

    testWidgets('displays three default tasks', (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      expect(find.byType(Card), findsNWidgets(3));
    });

    testWidgets('loads saved tasks from SharedPreferences', (tester) async {
      final savedTasks = json.encode([
        {
          'title': 'Saved Task 1',
          'courseCode': 'MATH101',
          'dueDate': '2026-07-15T00:00:00.000',
          'isComplete': false,
        },
        {
          'title': 'Saved Task 2',
          'courseCode': 'PHYS201',
          'dueDate': '2026-08-20T00:00:00.000',
          'isComplete': true,
        },
      ]);

      SharedPreferences.setMockInitialValues({'tasks': savedTasks});
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      expect(find.text('Saved Task 1'), findsOneWidget);
      expect(find.text('MATH101'), findsOneWidget);
      expect(find.text('Saved Task 2'), findsOneWidget);
      expect(find.text('PHYS201'), findsOneWidget);
      expect(find.byType(Card), findsNWidgets(2));
    });

    testWidgets('falls back to defaults when saved JSON is invalid',
        (tester) async {
      SharedPreferences.setMockInitialValues({'tasks': 'not valid json'});
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      expect(find.text('Read Chapter 4'), findsOneWidget);
      expect(find.byType(Card), findsNWidgets(3));
    });

    testWidgets('renders a floating action button', (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      expect(find.byType(FloatingActionButton), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets('tapping FAB opens the Add Task dialog', (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      expect(find.text('Add Task'), findsOneWidget);
      expect(find.widgetWithText(TextField, 'Title'), findsOneWidget);
      expect(find.widgetWithText(TextField, 'Course code'), findsOneWidget);
      expect(find.text('No due date selected'), findsOneWidget);
      expect(find.text('Pick date'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text('Save'), findsOneWidget);
    });

    testWidgets('Cancel button closes the dialog', (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(find.text('Add Task'), findsNothing);
    });

    testWidgets('checkboxes are rendered for each task', (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      expect(find.byType(Checkbox), findsNWidgets(3));
    });

    testWidgets('tapping a checkbox toggles task completion', (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      final checkboxes = find.byType(Checkbox);
      final firstCheckbox = tester.widget<Checkbox>(checkboxes.first);
      expect(firstCheckbox.value, false);

      await tester.tap(checkboxes.first);
      await tester.pumpAndSettle();

      final updatedCheckbox = tester.widget<Checkbox>(checkboxes.first);
      expect(updatedCheckbox.value, true);
    });

    testWidgets('each task shows a "Due:" date label', (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      expect(find.textContaining('Due:'), findsNWidgets(3));
    });

    testWidgets('displays saved task with isComplete checked', (tester) async {
      final savedTasks = json.encode([
        {
          'title': 'Completed Task',
          'courseCode': 'DONE100',
          'dueDate': '2026-07-01T00:00:00.000',
          'isComplete': true,
        },
      ]);

      SharedPreferences.setMockInitialValues({'tasks': savedTasks});
      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      final checkbox = tester.widget<Checkbox>(find.byType(Checkbox).first);
      expect(checkbox.value, true);
    });
  });
}
