import "package:flutter/material.dart";
import "package:shared_preferences/shared_preferences.dart";

class AppLanguage extends ChangeNotifier {
  static const _key = "app_language_code";
  Locale? _locale;
  Locale? get locale => _locale;

  static const supported = <Locale>[
    Locale("tr"), Locale("az"), Locale("en"),
  ];

  Future<void> load() async {
    final sp = await SharedPreferences.getInstance();
    final code = sp.getString(_key);
    if (code != null && supported.any((l) => l.languageCode == code)) {
      _locale = Locale(code);
    }
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    _locale = locale;
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_key, locale.languageCode);
    notifyListeners();
  }
}
