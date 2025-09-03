import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ThemeNotifier extends ChangeNotifier {
  static const _boxName = 'settings';
  static const _key = 'theme_mode'; 

  late final Box _box = Hive.box(_boxName);

  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  ThemeNotifier() {
    _load();
  }

  void _load() {
    final value = _box.get(_key, defaultValue: 'system') as String;
    _themeMode = _stringToThemeMode(value);
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _box.put(_key, _themeModeToString(mode));
    notifyListeners();
  }

  Future<void> toggleLightDark() async {
    if (_themeMode == ThemeMode.light) {
      await setThemeMode(ThemeMode.dark);
    } else {
      await setThemeMode(ThemeMode.light);
    }
  }

  String _themeModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.system: return 'system';
      case ThemeMode.light:  return 'light';
      case ThemeMode.dark:   return 'dark';
    }
  }

  ThemeMode _stringToThemeMode(String s) {
    switch (s) {
      case 'light':  return ThemeMode.light;
      case 'dark':   return ThemeMode.dark;
      case 'system':
      default:       return ThemeMode.system;
    }
  }
}
