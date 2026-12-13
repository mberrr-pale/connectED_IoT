import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageController extends ChangeNotifier {
  LanguageController._();

  static final LanguageController instance = LanguageController._();

  static const String _languageKey = 'app_language';

  Locale _locale = const Locale('id');

  Locale get locale => _locale;

  Future<void> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();

    final languageCode = prefs.getString(_languageKey) ?? 'id';

    _locale = Locale(languageCode);
  }

  Future<void> changeLanguage(String languageCode) async {
    if (languageCode != 'id' && languageCode != 'en') return;

    if (_locale.languageCode == languageCode) return;

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_languageKey, languageCode);

    _locale = Locale(languageCode);
    notifyListeners();
  }
}
