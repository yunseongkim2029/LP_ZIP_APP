import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Simple locale state holder with persistence.
/// This controls the app's [Locale] at runtime.
class LanguageProvider extends ChangeNotifier {
  static const String _prefKey = 'app_locale_code';

  Locale _locale = const Locale('ko');
  Locale get locale => _locale;

  /// Initialize from SharedPreferences if available.
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_prefKey);
    if (code != null && code.isNotEmpty) {
      _locale = Locale(code);
      notifyListeners();
    }
  }

  /// Set the locale and persist it.
  Future<void> setLocale(Locale locale) async {
    if (locale == _locale) return;
    _locale = locale;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, locale.languageCode);
  }

  /// Toggle between English and Korean.
  Future<void> toggle() async {
    final isKorean = _locale.languageCode == 'ko';
    await setLocale(Locale(isKorean ? 'en' : 'ko'));
  }
}


