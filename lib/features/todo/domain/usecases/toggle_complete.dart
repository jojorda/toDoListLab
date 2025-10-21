import 'package:todo_list_app/features/todo/domain/repositories/todo_repository.dart';

class ToggleComplete {
  final TodoRepository repository;

  ToggleComplete(this.repository);

  Future<void> call(String id) async {
    return await repository.toggleComplete(id);
  }
}
