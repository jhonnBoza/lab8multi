import 'package:flutter/material.dart';

class AppCurrency {
  const AppCurrency({
    required this.code,
    required this.symbol,
    required this.name,
  });

  final String code;
  final String symbol;
  final String name;
}

class CurrencyController {
  CurrencyController._();

  static const List<AppCurrency> available = [
    AppCurrency(code: 'USD', symbol: r'$', name: 'US Dollar'),
    AppCurrency(code: 'EUR', symbol: '€', name: 'Euro'),
    AppCurrency(code: 'PEN', symbol: 'S/', name: 'Sol Peruano'),
  ];

  static final ValueNotifier<AppCurrency> current =
      ValueNotifier<AppCurrency>(available.first);

  static void setCurrency(String code) {
    final match = available.where((c) => c.code == code);
    if (match.isNotEmpty) current.value = match.first;
  }

  static String format(double amount) {
    final c = current.value;
    return '${c.symbol}${amount.toStringAsFixed(2)}';
  }
}
