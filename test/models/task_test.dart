import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:midsem_exam/models/task.dart';

void main() {
  group('Task', () {
    group('constructor', () {
      test('creates a Task with required fields and default isComplete', () {
        final dueDate = DateTime(2026, 7, 1);
        final task = Task(
          title: 'Read Chapter 4',
          courseCode: 'INFT425',
          dueDate: dueDate,
        );

        expect(task.title, 'Read Chapter 4');
        expect(task.courseCode, 'INFT425');
        expect(task.dueDate, dueDate);
        expect(task.isComplete, false);
      });

      test('creates a Task with isComplete set to true', () {
        final task = Task(
          title: 'Submit lab',
          courseCode: 'CS101',
          dueDate: DateTime(2026, 8, 15),
          isComplete: true,
        );

        expect(task.isComplete, true);
      });

      test('isComplete is mutable', () {
        final task = Task(
          title: 'Task',
          courseCode: 'CS',
          dueDate: DateTime(2026, 1, 1),
        );

        expect(task.isComplete, false);
        task.isComplete = true;
        expect(task.isComplete, true);
      });
    });

    group('toJson', () {
      test('serializes all fields correctly', () {
        final dueDate = DateTime(2026, 7, 1, 12, 30);
        final task = Task(
          title: 'Read Chapter 4',
          courseCode: 'INFT425',
          dueDate: dueDate,
          isComplete: true,
        );

        final jsonMap = task.toJson();

        expect(jsonMap['title'], 'Read Chapter 4');
        expect(jsonMap['courseCode'], 'INFT425');
        expect(jsonMap['dueDate'], dueDate.toIso8601String());
        expect(jsonMap['isComplete'], true);
      });

      test('serializes isComplete as false by default', () {
        final task = Task(
          title: 'Task',
          courseCode: 'CS',
          dueDate: DateTime(2026, 1, 1),
        );

        expect(task.toJson()['isComplete'], false);
      });
    });

    group('fromJson', () {
      test('deserializes a valid JSON map', () {
        final jsonMap = {
          'title': 'Submit report',
          'courseCode': 'ENG205',
          'dueDate': '2026-08-20T00:00:00.000',
          'isComplete': true,
        };

        final task = Task.fromJson(jsonMap);

        expect(task.title, 'Submit report');
        expect(task.courseCode, 'ENG205');
        expect(task.dueDate, DateTime(2026, 8, 20));
        expect(task.isComplete, true);
      });

      test('defaults isComplete to false when missing', () {
        final jsonMap = {
          'title': 'Task',
          'courseCode': 'CS',
          'dueDate': '2026-01-01T00:00:00.000',
        };

        final task = Task.fromJson(jsonMap);

        expect(task.isComplete, false);
      });

      test('defaults isComplete to false when null', () {
        final jsonMap = {
          'title': 'Task',
          'courseCode': 'CS',
          'dueDate': '2026-01-01T00:00:00.000',
          'isComplete': null,
        };

        final task = Task.fromJson(jsonMap);

        expect(task.isComplete, false);
      });
    });

    group('round-trip serialization', () {
      test('toJson then fromJson preserves all fields', () {
        final original = Task(
          title: 'Prepare presentation',
          courseCode: 'ENG205',
          dueDate: DateTime(2026, 9, 10),
          isComplete: true,
        );

        final restored = Task.fromJson(original.toJson());

        expect(restored.title, original.title);
        expect(restored.courseCode, original.courseCode);
        expect(restored.dueDate, original.dueDate);
        expect(restored.isComplete, original.isComplete);
      });
    });

    group('listFromJson', () {
      test('parses a JSON string into a list of Tasks', () {
        final jsonString = json.encode([
          {
            'title': 'Task A',
            'courseCode': 'CS101',
            'dueDate': '2026-07-01T00:00:00.000',
            'isComplete': false,
          },
          {
            'title': 'Task B',
            'courseCode': 'CS102',
            'dueDate': '2026-08-01T00:00:00.000',
            'isComplete': true,
          },
        ]);

        final tasks = Task.listFromJson(jsonString);

        expect(tasks.length, 2);
        expect(tasks[0].title, 'Task A');
        expect(tasks[0].courseCode, 'CS101');
        expect(tasks[0].isComplete, false);
        expect(tasks[1].title, 'Task B');
        expect(tasks[1].courseCode, 'CS102');
        expect(tasks[1].isComplete, true);
      });

      test('returns empty list for empty JSON array', () {
        final tasks = Task.listFromJson('[]');

        expect(tasks, isEmpty);
      });
    });

    group('listToJson', () {
      test('serializes a list of Tasks to a JSON string', () {
        final tasks = [
          Task(
            title: 'Task A',
            courseCode: 'CS101',
            dueDate: DateTime(2026, 7, 1),
          ),
          Task(
            title: 'Task B',
            courseCode: 'CS102',
            dueDate: DateTime(2026, 8, 1),
            isComplete: true,
          ),
        ];

        final jsonString = Task.listToJson(tasks);
        final decoded = json.decode(jsonString) as List<dynamic>;

        expect(decoded.length, 2);
        expect(decoded[0]['title'], 'Task A');
        expect(decoded[1]['title'], 'Task B');
        expect(decoded[1]['isComplete'], true);
      });

      test('returns empty JSON array for empty list', () {
        final jsonString = Task.listToJson([]);

        expect(jsonString, '[]');
      });
    });

    group('listToJson / listFromJson round-trip', () {
      test('preserves list through serialization round-trip', () {
        final original = [
          Task(
            title: 'Alpha',
            courseCode: 'AA100',
            dueDate: DateTime(2026, 3, 15),
          ),
          Task(
            title: 'Beta',
            courseCode: 'BB200',
            dueDate: DateTime(2026, 6, 20),
            isComplete: true,
          ),
        ];

        final jsonString = Task.listToJson(original);
        final restored = Task.listFromJson(jsonString);

        expect(restored.length, original.length);
        for (var i = 0; i < original.length; i++) {
          expect(restored[i].title, original[i].title);
          expect(restored[i].courseCode, original[i].courseCode);
          expect(restored[i].dueDate, original[i].dueDate);
          expect(restored[i].isComplete, original[i].isComplete);
        }
      });
    });
  });
}
