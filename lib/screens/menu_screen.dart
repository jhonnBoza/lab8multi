import 'package:flutter/material.dart';

import '../app/app_routes.dart';
import '../i18n/app_strings.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final options = <_MenuOption>[
      _MenuOption(
        labelKey: 'menu_home',
        descKey: 'menu_home_desc',
        icon: Icons.home_outlined,
        color: const Color(0xFF1E40AF),
        route: AppRoutes.items,
      ),
      _MenuOption(
        labelKey: 'menu_profile',
        descKey: 'menu_profile_desc',
        icon: Icons.person_outline,
        color: const Color(0xFF0F766E),
        route: AppRoutes.profile,
      ),
      _MenuOption(
        labelKey: 'menu_settings',
        descKey: 'menu_settings_desc',
        icon: Icons.settings_outlined,
        color: const Color(0xFF92400E),
        route: AppRoutes.settings,
      ),
      _MenuOption(
        labelKey: 'menu_logout',
        descKey: 'menu_logout_desc',
        icon: Icons.logout_rounded,
        color: const Color(0xFFB91C1C),
        route: null,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: Icon(
                        Icons.person_outline,
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.t('menu_greeting'),
                            style: theme.textTheme.bodyMedium,
                          ),
                          Text(
                            AppStrings.t('menu_user_name'),
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton.filledTonal(
                      onPressed: () => Navigator.pushNamed(
                        context,
                        AppRoutes.settings,
                      ),
                      icon: const Icon(Icons.tune_rounded),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              sliver: SliverToBoxAdapter(
                child: Text(
                  AppStrings.t('menu_title'),
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList.separated(
                itemCount: options.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final option = options[index];
                  return _MenuCard(
                    option: option,
                    onTap: () => _onTap(context, option),
                  );
                },
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  void _onTap(BuildContext context, _MenuOption option) {
    if (option.route == null) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.login,
        (route) => false,
      );
    } else {
      Navigator.pushNamed(context, option.route!);
    }
  }
}

class _MenuOption {
  const _MenuOption({
    required this.labelKey,
    required this.descKey,
    required this.icon,
    required this.color,
    required this.route,
  });

  final String labelKey;
  final String descKey;
  final IconData icon;
  final Color color;
  final String? route;
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.option, required this.onTap});

  final _MenuOption option;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: option.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(option.icon, color: option.color, size: 26),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.t(option.labelKey),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      AppStrings.t(option.descKey),
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: theme.colorScheme.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
