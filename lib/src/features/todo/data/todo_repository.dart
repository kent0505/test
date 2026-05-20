import 'package:sqflite/sqflite.dart';

import '../models/todo.dart';

abstract interface class TodoRepository {
  const TodoRepository();

  Future<List<Todo>> loadTodos();
  Future<void> addTodo({required Todo model});
  Future<void> editTodo({required Todo model});
  Future<void> deleteTodo({required Todo model});
}

final class TodoRepositoryImpl implements TodoRepository {
  TodoRepositoryImpl({required Database db}) : _db = db;

  final Database _db;

  @override
  Future<List<Todo>> loadTodos() async {
    final maps = await _db.query(Todo.table);
    return maps.map((map) {
      return Todo.fromMap(map);
    }).toList();
  }

  @override
  Future<void> addTodo({required Todo model}) async {
    await _db.insert(
      Todo.table,
      model.toMap(),
    );
  }

  @override
  Future<void> editTodo({required Todo model}) async {
    await _db.update(
      Todo.table,
      model.toMap(),
      where: 'id = ?',
      whereArgs: [model.id],
    );
  }

  @override
  Future<void> deleteTodo({required Todo model}) async {
    await _db.delete(
      Todo.table,
      where: 'id = ?',
      whereArgs: [model.id],
    );
  }
}
