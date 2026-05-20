import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/error.dart';
import '../data/todo_repository.dart';
import '../models/todo.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository _repository;

  TodoBloc({required TodoRepository repository})
      : _repository = repository,
        super(TodoState.initial()) {
    on<TodoEvent>(
      (event, emit) => switch (event) {
        LoadTodos() => _loadTodos(event, emit),
        AddTodo() => _addTodo(event, emit),
        EditTodo() => _editTodo(event, emit),
        DeleteTodo() => _deleteTodo(event, emit),
      },
    );
  }

  void _loadTodos(
    LoadTodos event,
    Emitter<TodoState> emit,
  ) async {
    if (!state.loading) emit(state.copyWith(loading: true));
    final todos = await _repository.loadTodos();
    emit(state.copyWith(
      loading: false,
      todos: todos,
    ));
  }

  void _addTodo(
    AddTodo event,
    Emitter<TodoState> emit,
  ) async {
    emit(state.copyWith(loading: true));
    await _repository.addTodo(model: event.todo);
    add(LoadTodos());
  }

  void _editTodo(
    EditTodo event,
    Emitter<TodoState> emit,
  ) async {
    emit(state.copyWith(loading: true));
    await _repository.editTodo(model: event.todo);
    add(LoadTodos());
  }

  void _deleteTodo(
    DeleteTodo event,
    Emitter<TodoState> emit,
  ) async {
    emit(state.copyWith(loading: true));
    await _repository.deleteTodo(model: event.todo);
    add(LoadTodos());
  }
}
