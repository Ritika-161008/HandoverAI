import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class ThemePreferenceStore {
  Future<String?> readThemeMode();

  Future<void> writeThemeMode(String mode);
}

class AppThemeController extends ChangeNotifier {
  AppThemeController({ThemePreferenceStore? preferences})
    : _preferences = preferences ?? _SharedPreferencesThemeStore();

  static const _preferenceKey = 'app_theme_mode';

  final ThemePreferenceStore _preferences;
  ThemeMode _themeMode = ThemeMode.light;
  Future<void>? _loading;

  ThemeMode get themeMode => _themeMode;

  Future<void> load() => _loading ??= _load();

  Future<void> _load() async {
    final savedMode = await _preferences.readThemeMode();
    _themeMode = switch (savedMode) {
      'dark' => ThemeMode.dark,
      _ => ThemeMode.light,
    };
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    if (themeMode != ThemeMode.light && themeMode != ThemeMode.dark) {
      throw ArgumentError.value(
        themeMode,
        'themeMode',
        'Only light and dark are supported.',
      );
    }

    _themeMode = themeMode;
    notifyListeners();
    await _preferences.writeThemeMode(
      themeMode == ThemeMode.dark ? 'dark' : 'light',
    );
  }
}

class _SharedPreferencesThemeStore implements ThemePreferenceStore {
  @override
  Future<String?> readThemeMode() =>
      SharedPreferencesAsync().getString(AppThemeController._preferenceKey);

  @override
  Future<void> writeThemeMode(String mode) => SharedPreferencesAsync()
      .setString(AppThemeController._preferenceKey, mode);
}
