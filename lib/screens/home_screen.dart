import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:todo_task/models/todo.dart';
import 'package:todo_task/services/todo_storage.dart';
import 'package:todo_task/widgets/todo_input.dart';
import 'package:todo_task/widgets/todo_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();
  final TodoStorage _storage = TodoStorage();

  Future<void> _showEditDialog(Todo todo) async {
    final controller = TextEditingController(text: todo.title);

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Todo'),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'Update Task',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                await _storage.updateTodo(todo, controller.text);
                if (context.mounted) {
                  Navigator.pop(context);
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _addTodo() async {
    await _storage.addTodo(_controller.text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Todo>(TodoStorage.boxName);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Todo App'),
        centerTitle: true,
      ),
      body: Padding(
        padding: .all(16.0),
        child: Column(
          children: [
            TodoInput(controller: _controller, onAdd: _addTodo),
            const SizedBox(height: 16.0),
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: box.listenable(),
                builder: (context, Box<Todo> box, _) {
                  final todos = _storage.getTodos();

                  if (todos.isEmpty) {
                    return const Center(
                      child: Text(
                        'No tasks yet. Add your first one.',
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: todos.length,
                    itemBuilder: (context, index) {
                      final todo = todos[index];

                      return TodoItem(
                        todo: todo,
                        onToggle: (value) =>
                            _storage.toggleTodo(todo, value),
                        onDelete: () => _storage.deleteTodo(todo),
                        onEdit: () => _showEditDialog(todo),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
