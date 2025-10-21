import 'package:todo_list_app/features/todo/domain/entities/todo.dart';
import 'package:todo_list_app/features/todo/domain/repositories/todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final List<Todo> _todos = [];
  bool _initialized = false;

  void _initializeSampleData() {
    if (_initialized) return;
    _initialized = true;

    final now = DateTime.now();
    
    // Sample pending tasks
    _todos.addAll([
      Todo(
        id: '1',
        title: 'Complete Flutter project',
        description: 'Finish the to-do list application with all features',
        isCompleted: false,
        createdAt: now.subtract(const Duration(days: 2)),
      ),
      Todo(
        id: '2',
        title: 'Buy groceries',
        description: 'Milk, eggs, bread, vegetables, and fruits',
        isCompleted: false,
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      Todo(
        id: '3',
        title: 'Read a book',
        description: 'Continue reading "Clean Code" by Robert Martin',
        isCompleted: false,
        createdAt: now.subtract(const Duration(hours: 12)),
      ),
      Todo(
        id: '4',
        title: 'Exercise for 30 minutes',
        description: 'Morning workout routine - cardio and stretching',
        isCompleted: false,
        createdAt: now.subtract(const Duration(hours: 8)),
      ),
      // Sample completed tasks
      Todo(
        id: '5',
        title: 'Morning meditation',
        description: '10 minutes of mindfulness meditation',
        isCompleted: true,
        createdAt: now.subtract(const Duration(days: 1)),
        completedAt: now.subtract(const Duration(hours: 6)),
      ),
      Todo(
        id: '6',
        title: 'Reply to emails',
        description: 'Check and respond to important emails',
        isCompleted: true,
        createdAt: now.subtract(const Duration(days: 1)),
        completedAt: now.subtract(const Duration(hours: 4)),
      ),
    ]);
  }

  @override
  Future<List<Todo>> getTodos() async {
    _initializeSampleData();
    return List<Todo>.from(_todos);
  }

  @override
  Future<void> addTodo(Todo todo) async {
    _todos.add(todo);
  }

  @override
  Future<void> updateTodo(Todo todo) async {
    final index = _todos.indexWhere((t) => t.id == todo.id);
    if (index != -1) {
      _todos[index] = todo;
    }
  }

  @override
  Future<void> deleteTodo(String id) async {
    _todos.removeWhere((todo) => todo.id == id);
  }

  @override
  Future<void> toggleComplete(String id) async {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      final todo = _todos[index];
      final isCompleted = !todo.isCompleted;
      _todos[index] = todo.copyWith(
        isCompleted: isCompleted,
        completedAt: isCompleted ? DateTime.now() : null,
      );
    }
  }
}
