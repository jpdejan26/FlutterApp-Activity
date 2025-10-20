// ============================================================================
// FLUTTER ACTIVITY 4 - STATE MANAGEMENT PROVIDERS
// Todo Provider for Todo List App
// ============================================================================

import 'package:flutter/foundation.dart';

// ACTIVITY 4 - STATE MANAGEMENT: Task 5 - Todo list app using Provider
// TodoItem model for todo list functionality
class TodoItem {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime createdAt;

  TodoItem({
    required this.id,
    required this.title,
    required this.description,
    this.isCompleted = false,
    required this.createdAt,
  });

  TodoItem copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return TodoItem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

// ACTIVITY 4 - STATE MANAGEMENT: Task 5 - Todo list app using Provider
// ACTIVITY 4 - STATE MANAGEMENT: Task 2 - ChangeNotifier with Provider
class TodoProvider with ChangeNotifier {
  final List<TodoItem> _todos = [];

  List<TodoItem> get todos => List.unmodifiable(_todos);

  List<TodoItem> get completedTodos => _todos.where((todo) => todo.isCompleted).toList();

  List<TodoItem> get pendingTodos => _todos.where((todo) => !todo.isCompleted).toList();

  int get totalTodos => _todos.length;

  int get completedCount => completedTodos.length;

  int get pendingCount => pendingTodos.length;

  void addTodo(String title, String description) {
    final todo = TodoItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      createdAt: DateTime.now(),
    );
    _todos.add(todo);
    notifyListeners();
  }

  void toggleTodo(String id) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index >= 0) {
      _todos[index] = _todos[index].copyWith(
        isCompleted: !_todos[index].isCompleted,
      );
      notifyListeners();
    }
  }

  void updateTodo(String id, String title, String description) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index >= 0) {
      _todos[index] = _todos[index].copyWith(
        title: title,
        description: description,
      );
      notifyListeners();
    }
  }

  void deleteTodo(String id) {
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
  }

  void clearCompleted() {
    _todos.removeWhere((todo) => todo.isCompleted);
    notifyListeners();
  }

  void clearAll() {
    _todos.clear();
    notifyListeners();
  }
}
