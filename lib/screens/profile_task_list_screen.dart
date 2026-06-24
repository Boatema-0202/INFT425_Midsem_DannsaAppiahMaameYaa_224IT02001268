import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/task.dart';

class ProfileTaskListScreen extends StatefulWidget {
  const ProfileTaskListScreen({super.key});

  @override
  State<ProfileTaskListScreen> createState() => _ProfileTaskListScreenState();
}

class _ProfileTaskListScreenState extends State<ProfileTaskListScreen> {
  static const _storageKey = 'tasks';

  List<Task> _tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  List<Task> get _defaultTasks => [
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

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_storageKey);

    if (jsonString != null) {
      try {
        _tasks = Task.listFromJson(jsonString);
      } on FormatException catch (e) {
        developer.log('Corrupted task data, resetting to defaults', error: e);
        _tasks = _defaultTasks;
      }
    } else {
      _tasks = _defaultTasks;
    }

    setState(() {});
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, Task.listToJson(_tasks));
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();
    return '$day/$month/$year';
  }

  Future<void> _showAddTaskDialog() async {
    final titleController = TextEditingController();
    final courseCodeController = TextEditingController();
    DateTime? dueDate;

    await showDialog<void>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Add Task'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: titleController,
                    maxLength: 100,
                    decoration: const InputDecoration(labelText: 'Title'),
                  ),
                  TextField(
                    controller: courseCodeController,
                    maxLength: 20,
                    decoration: const InputDecoration(labelText: 'Course code'),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          dueDate == null
                              ? 'No due date selected'
                              : 'Due: ${_formatDate(dueDate!)}',
                        ),
                      ),
                      TextButton(
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now().subtract(const Duration(days: 365)),
                            lastDate: DateTime.now().add(const Duration(days: 365)),
                          );
                          if (picked != null) {
                            setState(() {
                              dueDate = picked;
                            });
                          }
                        },
                        child: const Text('Pick date'),
                      ),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: titleController.text.trim().isEmpty ||
                          courseCodeController.text.trim().isEmpty ||
                          dueDate == null
                      ? null
                      : () async {
                          final title = titleController.text.trim();
                          final courseCode = courseCodeController.text.trim();
                          if (title.length > 100 || courseCode.length > 20) {
                            return;
                          }
                          final navigator = Navigator.of(context);
                          setState(() {
                            _tasks.add(
                              Task(
                                title: title,
                                courseCode: courseCode,
                                dueDate: dueDate!,
                              ),
                            );
                          });
                          await _saveTasks();
                          navigator.pop();
                        },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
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
                  _saveTasks();
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
