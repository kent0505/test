part of 'todo_bloc.dart';

final class TodoState {
  TodoState({
    required this.todos,
    required this.loading,
    required this.error,
  });

  final List<Todo> todos;
  final bool loading;
  final MyError error;

  factory TodoState.initial() {
    return TodoState(
      todos: [],
      loading: false,
      error: MyError.none,
    );
  }

  TodoState copyWith({
    List<Todo>? todos,
    bool? loading,
    MyError? error,
  }) {
    return TodoState(
      todos: todos ?? this.todos,
      loading: loading ?? this.loading,
      error: error ?? this.error,
    );
  }
}
