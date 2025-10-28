import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  double _fontSize = 16.0;

  ThemeMode get themeMode => _themeMode;
  double get fontSize => _fontSize;

  static const String _themeKey = 'isDarkMode';
  static const String _fontKey = 'fontSize';

  ThemeProvider() {
    loadPreferences();
  }

  // Load settings from SharedPreferences
  Future<void> loadPreferences() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isDarkMode = prefs.getBool(_themeKey) ?? false;
    _themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;
    _fontSize = prefs.getDouble(_fontKey) ?? 16.0;
    notifyListeners();
  }

  // Toggle theme and save
  void toggleTheme(bool isDark) async {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool(_themeKey, isDark);
  }

  // Set font size and save
  void setFontSize(double size) async {
    _fontSize = size;
    notifyListeners();

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setDouble(_fontKey, size);
  }
}