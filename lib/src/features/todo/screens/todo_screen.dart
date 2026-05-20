import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/field.dart';
import '../bloc/todo_bloc.dart';
import '../models/todo.dart';
import '../widgets/todo_tile.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final todoController = TextEditingController();

  void onAdd() {
    final todo = Todo(title: todoController.text);
    context.read<TodoBloc>().add(AddTodo(todo: todo));
    todoController.clear();
  }

  void onDelete(Todo todo) {
    context.read<TodoBloc>().add(DeleteTodo(todo: todo));
  }

  @override
  void dispose() {
    todoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Field(
              controller: todoController,
              hintText: 'Title',
              fieldType: FieldType.text,
              suffixIcon: Field.icon(
                icon: Icons.add,
                onPressed: onAdd,
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<TodoBloc, TodoState>(
              builder: (context, state) {
                // if (state.loading) return const Loader();

                final todos = state.todos;

                return ListView.builder(
                  itemCount: todos.length,
                  itemBuilder: (context, index) {
                    return TodoTile(
                      todo: todos[index],
                      onPressed: onDelete,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
