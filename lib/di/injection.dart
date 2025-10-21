import 'package:get_it/get_it.dart';
import 'package:todo_list_app/features/todo/data/repositories/todo_repository_impl.dart';
import 'package:todo_list_app/features/todo/domain/repositories/todo_repository.dart';
import 'package:todo_list_app/features/todo/domain/usecases/add_todo.dart';
import 'package:todo_list_app/features/todo/domain/usecases/delete_todo.dart';
import 'package:todo_list_app/features/todo/domain/usecases/get_todos.dart';
import 'package:todo_list_app/features/todo/domain/usecases/toggle_complete.dart';
import 'package:todo_list_app/features/todo/domain/usecases/update_todo.dart';
import 'package:todo_list_app/features/todo/presentation/bloc/todo_bloc.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // Repository
  getIt.registerLazySingleton<TodoRepository>(() => TodoRepositoryImpl());

  // Use cases
  getIt.registerLazySingleton(() => GetTodos(getIt()));
  getIt.registerLazySingleton(() => AddTodo(getIt()));
  getIt.registerLazySingleton(() => UpdateTodo(getIt()));
  getIt.registerLazySingleton(() => DeleteTodo(getIt()));
  getIt.registerLazySingleton(() => ToggleComplete(getIt()));

  // Bloc
  getIt.registerFactory(
    () => TodoBloc(
      getTodos: getIt(),
      addTodoUseCase: getIt(),
      updateTodoUseCase: getIt(),
      deleteTodoUseCase: getIt(),
      toggleCompleteUseCase: getIt(),
    ),
  );
}
