import 'dart:convert';

class Task {
  final String title;
  final String courseCode;
  final DateTime dueDate;
  bool isComplete;

  Task({
    required this.title,
    required this.courseCode,
    required this.dueDate,
    this.isComplete = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'courseCode': courseCode,
      'dueDate': dueDate.toIso8601String(),
      'isComplete': isComplete,
    };
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    final title = json['title'];
    final courseCode = json['courseCode'];
    final dueDate = json['dueDate'];

    if (title is! String || title.isEmpty) {
      throw FormatException('Task JSON missing or invalid "title": $title');
    }
    if (courseCode is! String || courseCode.isEmpty) {
      throw FormatException(
          'Task JSON missing or invalid "courseCode": $courseCode');
    }
    if (dueDate is! String || dueDate.isEmpty) {
      throw FormatException(
          'Task JSON missing or invalid "dueDate": $dueDate');
    }

    final parsedDate = DateTime.tryParse(dueDate);
    if (parsedDate == null) {
      throw FormatException('Task JSON has unparseable "dueDate": $dueDate');
    }

    return Task(
      title: title,
      courseCode: courseCode,
      dueDate: parsedDate,
      isComplete: json['isComplete'] as bool? ?? false,
    );
  }

  static List<Task> listFromJson(String jsonString) {
    final dynamic decoded;
    try {
      decoded = json.decode(jsonString);
    } on FormatException catch (e) {
      throw FormatException('Invalid JSON when parsing task list: $e');
    }

    if (decoded is! List<dynamic>) {
      throw FormatException(
          'Expected a JSON array of tasks, got: ${decoded.runtimeType}');
    }

    return decoded.map((e) {
      if (e is! Map<String, dynamic>) {
        throw FormatException(
            'Expected a JSON object for task, got: ${e.runtimeType}');
      }
      return Task.fromJson(e);
    }).toList();
  }

  static String listToJson(List<Task> tasks) {
    final list = tasks.map((t) => t.toJson()).toList();
    return json.encode(list);
  }
}
