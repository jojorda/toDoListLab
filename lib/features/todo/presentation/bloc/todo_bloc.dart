import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:todo_list_app/features/todo/domain/usecases/add_todo.dart' as usecases;
import 'package:todo_list_app/features/todo/domain/usecases/delete_todo.dart' as usecases;
import 'package:todo_list_app/features/todo/domain/usecases/get_todos.dart';
import 'package:todo_list_app/features/todo/domain/usecases/toggle_complete.dart' as usecases;
import 'package:todo_list_app/features/todo/domain/usecases/update_todo.dart' as usecases;
import 'package:todo_list_app/features/todo/presentation/bloc/todo_event.dart';
import 'package:todo_list_app/features/todo/presentation/bloc/todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final GetTodos getTodos;
  final usecases.AddTodo addTodoUseCase;
  final usecases.UpdateTodo updateTodoUseCase;
  final usecases.DeleteTodo deleteTodoUseCase;
  final usecases.ToggleComplete toggleCompleteUseCase;

  TodoBloc({
    required this.getTodos,
    required this.addTodoUseCase,
    required this.updateTodoUseCase,
    required this.deleteTodoUseCase,
    required this.toggleCompleteUseCase,
  }) : super(const TodoState()) {
    on<LoadTodos>(_onLoadTodos);
    on<AddTodo>(_onAddTodo);
    on<UpdateTodo>(_onUpdateTodo);
    on<DeleteTodo>(_onDeleteTodo);
    on<ToggleComplete>(_onToggleComplete);
  }

  Future<void> _onLoadTodos(LoadTodos event, Emitter<TodoState> emit) async {
    emit(state.copyWith(status: TodoStatus.loading));
    try {
      final todos = await getTodos();
      emit(state.copyWith(
        status: TodoStatus.success,
        todos: todos,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: TodoStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onAddTodo(AddTodo event, Emitter<TodoState> emit) async {
    try {
      await addTodoUseCase(event.todo);
      add(LoadTodos());
    } catch (e) {
      emit(state.copyWith(
        status: TodoStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onUpdateTodo(UpdateTodo event, Emitter<TodoState> emit) async {
    try {
      await updateTodoUseCase(event.todo);
      add(LoadTodos());
    } catch (e) {
      emit(state.copyWith(
        status: TodoStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onDeleteTodo(DeleteTodo event, Emitter<TodoState> emit) async {
    try {
      await deleteTodoUseCase(event.id);
      add(LoadTodos());
    } catch (e) {
      emit(state.copyWith(
        status: TodoStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onToggleComplete(ToggleComplete event, Emitter<TodoState> emit) async {
    try {
      await toggleCompleteUseCase(event.id);
      add(LoadTodos());
    } catch (e) {
      emit(state.copyWith(
        status: TodoStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }
}
