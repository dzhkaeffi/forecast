import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  String _city = "Tallinn";
  Locale _locale = const Locale("en");

  String get city => _city;
  Locale get locale => _locale;

  SettingsProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    _city = prefs.getString("city") ?? "Tallinn";
    final langCode = prefs.getString("languageCode") ?? "en";
    _locale = Locale(langCode);
    notifyListeners();
  }

  Future<void> setCity(String city) async {
    _city = city.trim().isEmpty ? "Tallinn" : city.trim();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("city", _city);
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    _locale = locale;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("languageCode", locale.languageCode);
    notifyListeners();
  }
}
