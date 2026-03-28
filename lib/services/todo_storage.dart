import 'package:hive_ce/hive.dart';
import '../models/todo.dart';

class TodoStorage {
  static const String boxName = 'todos';

  Box<Todo> get box => Hive.box<Todo>(boxName);

  List<Todo> getTodos() {
    final todos = box.values.toList();
    todos.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return todos;
  }

  Future<void> addTodo(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    await box.add(
      Todo(title: trimmed, createdAt: DateTime.now()),
    );
  }

  Future<void> toggleTodo(Todo todo, bool value) async {
    todo.isCompleted = value;
    await todo.save();
  }

  Future<void> deleteTodo(Todo todo) async {
    await todo.delete();
  }

  Future<void> updateTodo(Todo todo, String newTitle) async {
    final trimmed = newTitle.trim();
    if(trimmed.isEmpty) return;

    todo.title = trimmed;
    await todo.save();
  }

}
