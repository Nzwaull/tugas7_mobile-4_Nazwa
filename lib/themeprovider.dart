import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _tema = ThemeMode.light;
  ThemeMode get tema => _tema;
  bool get isDarkMode => _tema == ThemeMode.dark;

  static const String _temaKey = 'theme_key';
  ThemeProvider() {
    _loadTema();
  }

  void _loadTema() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_temaKey) ?? false;
    _tema = isDark ? ThemeMode.dark : ThemeMode.dark;
    notifyListeners();
  }

  void toggleTheme(bool isOn) async {
    _tema = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_temaKey, isOn);
  }
}
