import 'package:shared_preferences/shared_preferences.dart';

import '../models/task.dart';

/// Encapsulates reading / writing [Task] lists via [SharedPreferences].
///
/// Extracting this from the screen removes the direct dependency on
/// SharedPreferences from UI code, making both easier to test.
class TaskStorageService {
  static const _storageKey = 'tasks';

  Future<List<Task>?> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_storageKey);
    if (jsonString == null) return null;

    try {
      return Task.listFromJson(jsonString);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, Task.listToJson(tasks));
  }
}
