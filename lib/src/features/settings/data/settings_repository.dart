import 'dart:ui';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants.dart';

abstract interface class SettingsRepository {
  const SettingsRepository();

  String getLocale();
  Future<void> setLocale(String value);

  int getModeIndex();
  Future<void> setModeIndex(int value);
}

final class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl({required SharedPreferences prefs}) : _prefs = prefs;

  final SharedPreferences _prefs;

  @override
  String getLocale() {
    final code = PlatformDispatcher.instance.locale.languageCode;
    return _prefs.getString(Keys.locale) ??
        (Locales.values.map((e) => e.name).contains(code)
            ? code
            : Locales.en.name);
  }

  @override
  Future<void> setLocale(String value) async {
    await _prefs.setString(Keys.locale, value);
  }

  @override
  int getModeIndex() {
    return _prefs.getInt(Keys.mode) ?? 0;
  }

  @override
  Future<void> setModeIndex(int value) async {
    await _prefs.setInt(Keys.mode, value);
  }
}
