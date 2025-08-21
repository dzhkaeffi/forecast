// lib/providers/theme_provider.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDark = false;
  double _fontScale = 1.0;

  ThemeProvider() {
    _load();
  }

  ThemeData get themeData {
    final base = _isDark ? ThemeData.dark() : ThemeData.light();
    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        bodyLarge:  base.textTheme.bodyLarge ?.copyWith(fontSize: 16 * _fontScale),
        bodyMedium: base.textTheme.bodyMedium?.copyWith(fontSize: 14 * _fontScale),
        bodySmall:  base.textTheme.bodySmall ?.copyWith(fontSize: 12 * _fontScale),
        titleLarge: base.textTheme.titleLarge?.copyWith(fontSize: 20 * _fontScale),
        titleMedium:base.textTheme.titleMedium?.copyWith(fontSize: 18 * _fontScale),
        titleSmall: base.textTheme.titleSmall ?.copyWith(fontSize: 16 * _fontScale),
      ),
    );
  }

  bool get isDark => _isDark;
  double get fontScale => _fontScale;

  void toggleTheme() {
    _isDark = !_isDark;
    _save();
    notifyListeners();
  }

  void setFontScale(double v) {
    _fontScale = v.clamp(0.8, 1.5);
    _save();
    notifyListeners();
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setBool('isDark', _isDark);
    await p.setDouble('fontScale', _fontScale);
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    _isDark = p.getBool('isDark') ?? false;
    _fontScale = p.getDouble('fontScale') ?? 1.0;
    notifyListeners();
  }
}
