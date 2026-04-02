import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/routes/route_names.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_radius.dart';
import '../../app/theme/app_spacing.dart';

enum UserShellTab { home, bookings, favorites, profile }

class UserTabScaffold extends StatelessWidget {
  const UserTabScaffold({
    super.key,
    required this.currentTab,
    required this.body,
  });

  final UserShellTab currentTab;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(bottom: false, child: body),
      bottomNavigationBar: UserBottomNavBar(currentTab: currentTab),
    );
  }
}

class UserBottomNavBar extends StatelessWidget {
  const UserBottomNavBar({super.key, required this.currentTab});

  final UserShellTab currentTab;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surfaceDark,
          borderRadius: BorderRadius.circular(AppRadius.xl + 6),
          border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.22),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            children: UserShellTab.values
                .map(
                  (tab) => Expanded(
                    child: _NavItem(
                      tab: tab,
                      isActive: tab == currentTab,
                      onTap: tab == currentTab
                          ? null
                          : () => _goToTab(context, tab),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }

  void _goToTab(BuildContext context, UserShellTab tab) {
    switch (tab) {
      case UserShellTab.home:
        context.go(RouteNames.userHome);
        return;
      case UserShellTab.bookings:
        context.go(RouteNames.myBookings);
        return;
      case UserShellTab.favorites:
        context.go(RouteNames.favorites);
        return;
      case UserShellTab.profile:
        context.go(RouteNames.profile);
        return;
    }
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.tab,
    required this.isActive,
    required this.onTap,
  });

  final UserShellTab tab;
  final bool isActive;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final color = isActive ? AppColors.primary : AppColors.textMutedOnDark;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.primary.withValues(alpha: 0.14)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.xl),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(_iconFor(tab), color: color, size: 22),
              const SizedBox(height: 6),
              Text(
                _labelFor(tab),
                style: theme.bodyMedium?.copyWith(
                  color: color,
                  fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static IconData _iconFor(UserShellTab tab) {
    switch (tab) {
      case UserShellTab.home:
        return Icons.home_rounded;
      case UserShellTab.bookings:
        return Icons.calendar_month_rounded;
      case UserShellTab.favorites:
        return Icons.favorite_rounded;
      case UserShellTab.profile:
        return Icons.person_rounded;
    }
  }

  static String _labelFor(UserShellTab tab) {
    switch (tab) {
      case UserShellTab.home:
        return 'Home';
      case UserShellTab.bookings:
        return 'Bookings';
      case UserShellTab.favorites:
        return 'Favorites';
      case UserShellTab.profile:
        return 'Profile';
    }
  }
}
