import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;
  ThemeMode get themeMode => _themeMode;

  void changeTheme(bool isOn) {
    _themeMode = isOn ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}
