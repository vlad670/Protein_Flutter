import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  SettingsStorage(this._prefs);

  final SharedPreferencesWithCache _prefs;

  static const String _themeModeKey = 'theme_mode';
  static const String _localeCodeKey = 'locale_code';

  static const Set<String> keys = {_themeModeKey, _localeCodeKey};

  static Future<SettingsStorage> create() async {
    final prefs = await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(allowList: keys),
    );
    return SettingsStorage(prefs);
  }

  ThemeMode get themeMode => switch (_prefs.getString(_themeModeKey)) {
    'dark' => ThemeMode.dark,
    _ => ThemeMode.light,
  };

  Future<void> setThemeMode(ThemeMode mode) =>
      _prefs.setString(_themeModeKey, mode.name);

  Locale? get locale => switch (_prefs.getString(_localeCodeKey)) {
    'ru' => const Locale('ru'),
    'en' => const Locale('en'),
    _ => null,
  };

  Future<void> setLocale(Locale locale) =>
      _prefs.setString(_localeCodeKey, locale.languageCode);
}
