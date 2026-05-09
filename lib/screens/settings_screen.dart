import 'package:flutter/material.dart';

import '../app/currency_controller.dart';
import '../app/locale_controller.dart';
import '../app/theme_controller.dart';
import '../i18n/app_strings.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.t('settings_title'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          _SectionHeader(AppStrings.t('settings_appearance')),
          Card(
            child: ValueListenableBuilder<ThemeMode>(
              valueListenable: ThemeController.mode,
              builder: (context, mode, _) {
                final isDark = mode == ThemeMode.dark;
                return SwitchListTile.adaptive(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  secondary: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      isDark
                          ? Icons.dark_mode_rounded
                          : Icons.light_mode_rounded,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                  title: Text(AppStrings.t('settings_dark_mode')),
                  subtitle: Text(
                    isDark
                        ? AppStrings.t('settings_dark_active')
                        : AppStrings.t('settings_light_active'),
                    style: theme.textTheme.bodySmall,
                  ),
                  value: isDark,
                  onChanged: ThemeController.setDark,
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          _SectionHeader(AppStrings.t('settings_preferences')),
          Card(
            child: Column(
              children: [
                _SettingsTile(
                  icon: Icons.language_rounded,
                  title: AppStrings.t('settings_language'),
                  trailing:
                      '${LocaleController.current.flag}  ${LocaleController.current.label}',
                  onTap: () => _showLanguageSheet(context),
                ),
                const Divider(height: 1, indent: 72),
                _SettingsTile(
                  icon: Icons.attach_money_rounded,
                  title: AppStrings.t('settings_currency'),
                  trailing:
                      '${CurrencyController.current.value.symbol} ${CurrencyController.current.value.code}',
                  onTap: () => _showCurrencySheet(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _SectionHeader(AppStrings.t('settings_information')),
          Card(
            child: Column(
              children: [
                _SettingsTile(
                  icon: Icons.help_outline_rounded,
                  title: AppStrings.t('settings_help'),
                  onTap: () {},
                ),
                const Divider(height: 1, indent: 72),
                _SettingsTile(
                  icon: Icons.privacy_tip_outlined,
                  title: AppStrings.t('settings_privacy'),
                  onTap: () {},
                ),
                const Divider(height: 1, indent: 72),
                _SettingsTile(
                  icon: Icons.info_outline_rounded,
                  title: AppStrings.t('settings_about'),
                  onTap: () => _showAbout(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Center(
            child: Text(
              'Lab 8 · ${AppStrings.t('app_version')} 1.0.0',
              style: theme.textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }

  void _showLanguageSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                AppStrings.t('settings_select_language'),
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            ...LocaleController.available.map(
              (lang) => ListTile(
                leading: Text(lang.flag, style: const TextStyle(fontSize: 22)),
                title: Text(lang.label),
                trailing: lang.code == LocaleController.code.value
                    ? Icon(
                        Icons.check_rounded,
                        color: Theme.of(context).colorScheme.primary,
                      )
                    : null,
                onTap: () {
                  LocaleController.setLanguage(lang.code);
                  Navigator.pop(context);
                },
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  void _showCurrencySheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                AppStrings.t('settings_select_currency'),
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            ...CurrencyController.available.map(
              (currency) => ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    currency.symbol,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                title: Text('${currency.code} · ${currency.name}'),
                trailing: currency.code ==
                        CurrencyController.current.value.code
                    ? Icon(
                        Icons.check_rounded,
                        color: Theme.of(context).colorScheme.primary,
                      )
                    : null,
                onTap: () {
                  CurrencyController.setCurrency(currency.code);
                  Navigator.pop(context);
                },
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  void _showAbout(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Lab 8',
      applicationVersion: '1.0.0',
      applicationIcon: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Icon(Icons.flutter_dash, color: Colors.white, size: 32),
      ),
      children: [Text(AppStrings.t('about_description'))],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 16, 8, 10),
      child: Text(
        text.toUpperCase(),
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.primary,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: theme.colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: theme.colorScheme.onPrimaryContainer,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailing != null) ...[
            Text(trailing!, style: theme.textTheme.bodyMedium),
            const SizedBox(width: 6),
          ],
          Icon(
            Icons.chevron_right_rounded,
            color: theme.colorScheme.outline,
          ),
        ],
      ),
      onTap: onTap,
    );
  }
}
