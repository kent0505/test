import 'package:flutter/material.dart';

import '../constants.dart';

class Snack extends StatelessWidget {
  const Snack({super.key, required this.message});

  final String message;

  static void show(
    BuildContext context,
    String message,
  ) {
    if (message.isEmpty) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        elevation: 0,
        padding: const EdgeInsets.only(bottom: 120),
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.transparent,
        behavior: SnackBarBehavior.floating,
        content: Snack(message: message),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: colors.tertiary3,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          message,
          style: TextStyle(
            color: colors.text,
            fontSize: 14,
            fontFamily: AppFonts.main,
          ),
        ),
      ),
    );
  }
}
