import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test/src/core/utils.dart';

import '../../../core/themes.dart';
import '../data/settings_repository.dart';

part 'settings_event.dart';
part 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SettingsRepository _repository;

  SettingsBloc({required SettingsRepository repository})
      : _repository = repository,
        super(SettingsState.initial()) {
    on<SettingsEvent>(
      (event, emit) => switch (event) {
        LoadSettings() => _loadSettings(event, emit),
        SetLocale() => _setLocale(event, emit),
        SetThemeMode() => _setThemeMode(event, emit),
      },
    );
  }

  void _loadSettings(
    LoadSettings event,
    Emitter<SettingsState> emit,
  ) {
    final locale = _repository.getLocale();
    final index = _repository.getModeIndex();

    logger(locale);
    logger(index);

    emit(state.copyWith(
      locale: Locale(locale),
      mode: MyTheme.values.length >= index
          ? MyTheme.values[index]
          : MyTheme.light,
    ));
  }

  void _setLocale(
    SetLocale event,
    Emitter<SettingsState> emit,
  ) async {
    final locale = event.locale;
    if (_repository.getLocale() == locale) return;
    await _repository.setLocale(locale);
    emit(state.copyWith(locale: Locale(locale)));
  }

  void _setThemeMode(
    SetThemeMode event,
    Emitter<SettingsState> emit,
  ) async {
    final mode = event.mode;
    if (_repository.getModeIndex() == mode.index) return;
    await _repository.setModeIndex(mode.index);
    emit(state.copyWith(mode: mode));
  }
}
