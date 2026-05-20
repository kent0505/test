import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:dio/dio.dart';

import 'l10n/app_localizations.dart';
import 'src/core/themes.dart';
import 'src/features/album/bloc/album_bloc.dart';
import 'src/features/todo/bloc/todo_bloc.dart';
import 'src/features/album/data/album_repository.dart';
import 'src/features/todo/data/todo_repository.dart';
import 'src/features/todo/models/todo.dart';
import 'src/features/home/screens/home_screen.dart';
import 'src/features/settings/bloc/settings_bloc.dart';
import 'src/features/settings/data/settings_repository.dart';

// adb tcpip 5555 && adb connect 192.168.0.190

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  final prefs = await SharedPreferences.getInstance();
  // await prefs.clear();

  // await deleteDatabase(join(await getDatabasesPath(), 'data.db'));
  final db = await openDatabase(
    join(await getDatabasesPath(), 'data.db'),
    version: 1,
    onCreate: (db, version) async {
      await db.execute(Todo.create);
    },
  );

  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      validateStatus: (status) => true,
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<TodoRepository>(
          create: (context) => TodoRepositoryImpl(db: db),
        ),
        RepositoryProvider<AlbumRepository>(
          create: (context) => AlbumRepositoryImpl(dio: dio),
        ),
        RepositoryProvider<SettingsRepository>(
          create: (context) => SettingsRepositoryImpl(prefs: prefs),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => TodoBloc(
              repository: context.read<TodoRepository>(),
            )..add(LoadTodos()),
          ),
          BlocProvider(
            create: (context) => AlbumBloc(
              repository: context.read<AlbumRepository>(),
            ),
          ),
          BlocProvider(
            create: (context) => SettingsBloc(
              repository: context.read<SettingsRepository>(),
            )..add(LoadSettings()),
          ),
        ],
        child: BlocBuilder<SettingsBloc, SettingsState>(
          builder: (context, state) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: state.locale,
              theme: Themes(mode: state.mode).theme,
              home: const HomeScreen(),
            );
          },
        ),
      ),
    ),
  );
}
