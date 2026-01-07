import 'package:flutter/material.dart';

class ThemeController {
  static ValueNotifier<ThemeMode> themeMode =
  ValueNotifier(ThemeMode.light);

  static bool get isDark =>
      themeMode.value == ThemeMode.dark;

  static void toggleTheme(bool isDark) {
    themeMode.value = isDark ? ThemeMode.dark : ThemeMode.light;
  }
}