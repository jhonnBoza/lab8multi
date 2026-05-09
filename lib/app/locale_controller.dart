import 'package:flutter/material.dart';

class AppLanguage {
  const AppLanguage({
    required this.code,
    required this.label,
    required this.flag,
  });

  final String code;
  final String label;
  final String flag;
}

class LocaleController {
  LocaleController._();

  static const List<AppLanguage> available = [
    AppLanguage(code: 'es', label: 'Español', flag: '🇪🇸'),
    AppLanguage(code: 'en', label: 'English', flag: '🇺🇸'),
    AppLanguage(code: 'pt', label: 'Português', flag: '🇧🇷'),
  ];

  static final ValueNotifier<String> code = ValueNotifier<String>('es');

  static AppLanguage get current =>
      available.firstWhere((l) => l.code == code.value);

  static void setLanguage(String langCode) {
    if (available.any((l) => l.code == langCode)) {
      code.value = langCode;
    }
  }
}
