import 'package:flutter/material.dart';

import 'app/app_routes.dart';
import 'app/app_theme.dart';
import 'app/currency_controller.dart';
import 'app/locale_controller.dart';
import 'app/theme_controller.dart';
import 'screens/items_list_screen.dart';
import 'screens/login_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/product_registration_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  runApp(const Lab8App());
}

class Lab8App extends StatelessWidget {
  const Lab8App({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.mode,
      builder: (context, themeMode, _) {
        return ValueListenableBuilder<String>(
          valueListenable: LocaleController.code,
          builder: (context, lang, child1) {
            return ValueListenableBuilder<AppCurrency>(
              valueListenable: CurrencyController.current,
              builder: (context, currency, child2) {
                return MaterialApp(
                  title: 'Lab 8',
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme.light(),
                  darkTheme: AppTheme.dark(),
                  themeMode: themeMode,
                  initialRoute: AppRoutes.login,
                  routes: {
                    AppRoutes.login: (_) => const LoginScreen(),
                    AppRoutes.menu: (_) => const MenuScreen(),
                    AppRoutes.items: (_) => const ItemsListScreen(),
                    AppRoutes.productRegistration: (_) =>
                        const ProductRegistrationScreen(),
                    AppRoutes.profile: (_) => const ProfileScreen(),
                    AppRoutes.settings: (_) => const SettingsScreen(),
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
