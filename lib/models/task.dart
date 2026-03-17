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
    return Task(
      title: json['title'] as String,
      courseCode: json['courseCode'] as String,
      dueDate: DateTime.parse(json['dueDate'] as String),
      isComplete: json['isComplete'] as bool? ?? false,
    );
  }

  static List<Task> listFromJson(String jsonString) {
    final list = json.decode(jsonString) as List<dynamic>;
    return list.map((e) => Task.fromJson(e as Map<String, dynamic>)).toList();
  }

  static String listToJson(List<Task> tasks) {
    final list = tasks.map((t) => t.toJson()).toList();
    return json.encode(list);
  }
}
