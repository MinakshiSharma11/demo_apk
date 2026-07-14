import 'package:flutter/material.dart';

/// Controls the app's current [ThemeMode] (light / dark).
///
/// Wired up in `app.dart` and read from the Profile screen's "Dark mode"
/// switch. Notifies listeners so `MaterialApp` rebuilds instantly on toggle.
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }
}
