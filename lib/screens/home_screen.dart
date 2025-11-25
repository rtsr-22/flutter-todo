import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../widgets/todo_tile.dart';
import '../widgets/add_todo_sheet.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Todo> _todos = <Todo>[
    Todo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Learn Flutter basics',
      createdAt: DateTime.now(),
    ),
  ];

  void _addTodo(String title) {
    final todo = Todo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      createdAt: DateTime.now(),
    );
    setState(() => _todos.insert(0, todo));
  }

  void _toggleTodo(String id, bool value) {
    final i = _todos.indexWhere((t) => t.id == id);
    if (i == -1) return;
    setState(() => _todos[i].isDone = value);
  }

  void _deleteTodo(String id) {
    setState(() => _todos.removeWhere((t) => t.id == id));
  }

  void _openAddSheet() async {
    final title = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => const AddTodoSheet(),
    );
    if (title != null && title.trim().isNotEmpty) {
      _addTodo(title);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('To‑Do'),
      ),
      body: _todos.isEmpty
          ? const Center(
              child: Text(
                'No tasks yet. Tap + to add.',
                style: TextStyle(color: Colors.grey),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _todos.length,
              separatorBuilder: (_, __) => const SizedBox(height:4 ),
              itemBuilder: (context, index) {
                final todo = _todos[index];
                return Dismissible(
                  key: ValueKey(todo.id),
                  background: Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 20),
                    color: Colors.red.withOpacity(0.15),
                    child: const Icon(Icons.delete_outline),
                  ),
                  secondaryBackground: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    color: Colors.red.withOpacity(0.15),
                    child: const Icon(Icons.delete_outline),
                  ),
                  onDismissed: (_) => _deleteTodo(todo.id),
                  child: TodoTile(
                    todo: todo,
                    onToggle: (value) => _toggleTodo(todo.id, value),
                    onDelete: () => _deleteTodo(todo.id),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddSheet,
        tooltip: 'Add task',
        child: const Icon(Icons.add),
      ),
    );
  }
}

