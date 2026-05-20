import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants.dart';
import '../../../core/themes.dart';
import '../../../core/widgets/button.dart';
import '../../album/screens/album_screen.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../../todo/screens/todo_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _Button(
            title: 'Todos',
            onPressed: () {
              context.push(const TodoScreen());
            },
          ),
          const SizedBox(height: 16),
          _Button(
            title: 'Albums',
            onPressed: () {
              context.push(const AlbumScreen());
            },
          ),
          const SizedBox(height: 16),
          _Button(
            title: 'Albums error',
            onPressed: () {
              context.push(const AlbumScreen(error: true));
            },
          ),
          const SizedBox(height: 16),
          _Button(
            title: l.themeLight,
            onPressed: () {
              context
                  .read<SettingsBloc>()
                  .add(SetThemeMode(mode: MyTheme.light));
            },
          ),
          const SizedBox(height: 16),
          _Button(
            title: l.themeDark,
            onPressed: () {
              context
                  .read<SettingsBloc>()
                  .add(SetThemeMode(mode: MyTheme.dark));
            },
          ),
          const SizedBox(height: 16),
          _Button(
            title: Locales.en.title,
            onPressed: () {
              context
                  .read<SettingsBloc>()
                  .add(SetLocale(locale: Locales.en.name));
            },
          ),
          const SizedBox(height: 16),
          _Button(
            title: Locales.ru.title,
            onPressed: () {
              context
                  .read<SettingsBloc>()
                  .add(SetLocale(locale: Locales.ru.name));
            },
          ),
        ],
      ),
    );
  }
}

class _Button extends StatelessWidget {
  const _Button({
    required this.title,
    required this.onPressed,
  });

  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: colors.tertiary1,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Button(
        onPressed: onPressed,
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: colors.text,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
