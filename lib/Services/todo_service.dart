// lib/services/todo_service.dart
import 'package:firebase_database/firebase_database.dart';
import '../Models/todo.dart';

class TodoService {
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref();

  void addTodo(Todo todo) {
    final newRef = _dbRef.child('users/${todo.uid}/todos').push();
    todo.id = newRef.key;
    newRef.set(todo.toMap());
  }

  void updateTodo(Todo todo) {
    if (todo.id != null) {
      _dbRef.child('users/${todo.uid}/todos/${todo.id}').update(todo.toMap());
    }
  }

  void deleteTodo(Todo todo) {
    if (todo.id != null) {
      _dbRef.child('users/${todo.uid}/todos/${todo.id}').remove();
    }
  }
}