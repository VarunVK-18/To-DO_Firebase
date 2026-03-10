import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TaskService {
  final DatabaseReference _db = FirebaseDatabase.instance.ref();

  // Add a new task
  Future<void> addTask(String title) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      final taskRef = _db.child('tasks/${user.uid}').push();
      await taskRef.set({
        'title': title,
        'completed': false,
      });
    }
  }

  // Update task (title or completed status)
  Future<void> updateTask(String taskId, String title, bool completed) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await _db.child('tasks/${user.uid}/$taskId').update({
        'title': title,
        'completed': completed,
      });
    }
  }

  // Delete task
  Future<void> deleteTask(String taskId) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await _db.child('tasks/${user.uid}/$taskId').remove();
    }
  }

  // Get all tasks for the user (as a Firebase Query)
  Query getTasks() {
    final user = FirebaseAuth.instance.currentUser;
    return _db.child('tasks/${user!.uid}');
  }
}