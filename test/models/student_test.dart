import 'package:flutter_test/flutter_test.dart';
import 'package:midsem_exam/models/students.dart';

void main() {
  group('Student', () {
    test('creates a Student with valid fields', () {
      final student = Student(
        name: 'Maame Yaa',
        studentID: '224IT02001268',
        programme: 'INFT',
        level: 200,
      );

      expect(student.name, 'Maame Yaa');
      expect(student.studentID, '224IT02001268');
      expect(student.programme, 'INFT');
      expect(student.level, 200);
    });

    test('accepts level 100 (minimum boundary)', () {
      final student = Student(
        name: 'Test',
        studentID: 'ID001',
        programme: 'CS',
        level: 100,
      );

      expect(student.level, 100);
    });

    test('accepts level 400 (maximum boundary)', () {
      final student = Student(
        name: 'Test',
        studentID: 'ID002',
        programme: 'CS',
        level: 400,
      );

      expect(student.level, 400);
    });

    test('accepts level 300 (mid-range)', () {
      final student = Student(
        name: 'Test',
        studentID: 'ID003',
        programme: 'CS',
        level: 300,
      );

      expect(student.level, 300);
    });

    test('throws AssertionError when level is below 100', () {
      expect(
        () => Student(
          name: 'Test',
          studentID: 'ID004',
          programme: 'CS',
          level: 50,
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('throws AssertionError when level is above 400', () {
      expect(
        () => Student(
          name: 'Test',
          studentID: 'ID005',
          programme: 'CS',
          level: 500,
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('throws AssertionError when level is 0', () {
      expect(
        () => Student(
          name: 'Test',
          studentID: 'ID006',
          programme: 'CS',
          level: 0,
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('throws AssertionError when level is negative', () {
      expect(
        () => Student(
          name: 'Test',
          studentID: 'ID007',
          programme: 'CS',
          level: -100,
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('stores an empty name without error', () {
      final student = Student(
        name: '',
        studentID: 'ID008',
        programme: 'CS',
        level: 100,
      );

      expect(student.name, '');
    });

    test('stores an empty studentID without error', () {
      final student = Student(
        name: 'Test',
        studentID: '',
        programme: 'CS',
        level: 200,
      );

      expect(student.studentID, '');
    });
  });
}
