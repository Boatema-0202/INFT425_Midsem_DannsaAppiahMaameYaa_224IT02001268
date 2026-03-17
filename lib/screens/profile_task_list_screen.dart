import 'package:flutter/material.dart';

import '../models/task.dart';

class ProfileTaskListScreen extends StatefulWidget {
  const ProfileTaskListScreen({super.key});

  @override
  State<ProfileTaskListScreen> createState() => _ProfileTaskListScreenState();
}

class _ProfileTaskListScreenState extends State<ProfileTaskListScreen> {
  final List<Task> _tasks = [
    Task(
      title: 'Read Chapter 4',
      courseCode: 'INFT425',
      dueDate: DateTime.now().add(const Duration(days: 3)),
    ),
    Task(
      title: 'Submit lab report',
      courseCode: 'CS101',
      dueDate: DateTime.now().add(const Duration(days: 7)),
    ),
    Task(
      title: 'Prepare presentation',
      courseCode: 'ENG205',
      dueDate: DateTime.now().add(const Duration(days: 10)),
    ),
  ];

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();
    return '$day/$month/$year';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task List'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(task.title),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.courseCode),
                  const SizedBox(height: 4),
                  Text('Due: ${_formatDate(task.dueDate)}'),
                ],
              ),
              trailing: Checkbox(
                value: task.isComplete,
                onChanged: (value) {
                  setState(() {
                    task.isComplete = value ?? false;
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
