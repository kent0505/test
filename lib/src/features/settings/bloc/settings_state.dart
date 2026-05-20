part of 'settings_bloc.dart';

final class SettingsState {
  SettingsState({
    required this.locale,
    required this.mode,
  });

  final Locale locale;
  final MyTheme mode;

  factory SettingsState.initial() {
    return SettingsState(
      locale: Locale(PlatformDispatcher.instance.locale.languageCode),
      mode: MyTheme.light,
    );
  }

  SettingsState copyWith({
    Locale? locale,
    MyTheme? mode,
  }) {
    return SettingsState(
      locale: locale ?? this.locale,
      mode: mode ?? this.mode,
    );
  }
}
