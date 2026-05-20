import 'package:flutter/material.dart';

import '../../../core/constants.dart';
import '../../../core/widgets/button.dart';
import '../models/todo.dart';

class TodoTile extends StatelessWidget {
  const TodoTile({
    super.key,
    required this.todo,
    required this.onPressed,
  });

  final Todo todo;
  final void Function(Todo) onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Button(
      onPressed: () {
        onPressed.call(todo);
      },
      child: Text(
        todo.title,
        style: TextStyle(
          color: colors.text,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
