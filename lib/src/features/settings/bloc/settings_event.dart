part of 'settings_bloc.dart';

@immutable
sealed class SettingsEvent {}

final class LoadSettings extends SettingsEvent {}

final class SetLocale extends SettingsEvent {
  SetLocale({required this.locale});

  final String locale;
}

final class SetThemeMode extends SettingsEvent {
  SetThemeMode({required this.mode});

  final MyTheme mode;
}
