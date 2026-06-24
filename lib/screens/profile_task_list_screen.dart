import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../models/task.dart';
import '../services/task_storage_service.dart';
import '../utils/date_formatter.dart';
import '../widgets/app_text_field.dart';

class ProfileTaskListScreen extends StatefulWidget {
  const ProfileTaskListScreen({super.key});

  @override
  State<ProfileTaskListScreen> createState() => _ProfileTaskListScreenState();
}

class _ProfileTaskListScreenState extends State<ProfileTaskListScreen> {
  final _storageService = TaskStorageService();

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
    final loaded = await _storageService.loadTasks();
    _tasks = loaded ?? _defaultTasks;
    setState(() {});
  }

  Future<void> _saveTasks() async {
    await _storageService.saveTasks(_tasks);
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
                  AppTextField(
                    controller: titleController,
                    label: 'Title',
                  ),
                  AppTextField(
                    controller: courseCodeController,
                    label: 'Course code',
                  ),
                  const SizedBox(height: AppConstants.spacingMD),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          dueDate == null
                              ? 'No due date selected'
                              : 'Due: ${DateFormatter.dayMonthYear(dueDate!)}',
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
                          final navigator = Navigator.of(context);
                          setState(() {
                            _tasks.add(
                              Task(
                                title: titleController.text.trim(),
                                courseCode: courseCodeController.text.trim(),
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
        padding: AppConstants.screenPadding,
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          return Card(
            margin: const EdgeInsets.only(bottom: AppConstants.spacingMD),
            child: ListTile(
              title: Text(task.title),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.courseCode),
                  const SizedBox(height: AppConstants.spacingXS),
                  Text('Due: ${DateFormatter.dayMonthYear(task.dueDate)}'),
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
