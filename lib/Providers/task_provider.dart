import 'package:flutter/material.dart';
import '../services/task_service.dart';

class TaskProvider with ChangeNotifier {
  final TaskService _taskService = TaskService();
  List<Map<String, dynamic>> tasks = [];

  TaskProvider() {
    fetchTasks();
  }

  // Fetch tasks from Firebase
  void fetchTasks() {
    _taskService.getTasks().onValue.listen((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;

      if (data != null) {
        tasks = data.entries.map((e) {
          return {
            'id': e.key,
            'title': e.value['title'],
            'completed': e.value['completed'],
          };
        }).toList();
      } else {
        tasks = [];
      }
      notifyListeners();
    });
  }

  // Add a task
  Future<void> addTask(String title) async {
    await _taskService.addTask(title);
  }

  // Update a task
  Future<void> updateTask(String id, String title, bool completed) async {
    await _taskService.updateTask(id, title, completed);
  }

  // Delete a task
  Future<void> deleteTask(String id) async {
    await _taskService.deleteTask(id);
  }
}